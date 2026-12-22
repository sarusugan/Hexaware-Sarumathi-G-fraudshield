-- DAY 7 - SET 2: BANK LOAN PORTFOLIO
-- SQL Server 2025 / T-SQL
-- The "as of" date is fixed at 2026-12-22 to make overdue and 60-day results reproducible.
USE BankLoanDB;
GO
DECLARE @AsOfDate DATE = '2026-12-22';

-- Q1. Loans overdue by more than three instalments.
-- Assumption: count whole monthly instalments elapsed since the most recent repayment.
WITH LastPayment AS (
    SELECT LoanID,MAX(RepaymentDate) AS LastRepaymentDate
    FROM dbo.Repayments GROUP BY LoanID
)
SELECT l.LoanID,c.CustomerName,b.BranchName,l.MonthlyInstallment,
       lp.LastRepaymentDate,
       DATEDIFF(MONTH,COALESCE(lp.LastRepaymentDate,l.LoanDate),@AsOfDate) AS MissedMonthlyPeriods
FROM dbo.Loans l
JOIN dbo.Customers c ON c.CustomerID=l.CustomerID
JOIN dbo.Branches b ON b.BranchID=l.BranchID
LEFT JOIN LastPayment lp ON lp.LoanID=l.LoanID
WHERE l.LoanStatus IN ('Active','Defaulted')
  AND DATEDIFF(MONTH,COALESCE(lp.LastRepaymentDate,l.LoanDate),@AsOfDate)>3
ORDER BY MissedMonthlyPeriods DESC,l.LoanID;
GO

-- Q2. Customers who have loans in more than one branch.
SELECT c.CustomerID,c.CustomerName,COUNT(DISTINCT l.BranchID) AS BranchCount
FROM dbo.Customers c
JOIN dbo.Loans l ON l.CustomerID=c.CustomerID
GROUP BY c.CustomerID,c.CustomerName
HAVING COUNT(DISTINCT l.BranchID)>1;
GO

-- Q3. Guarantors who are also borrowers (self-relationship through Customers).
SELECT DISTINCT g.CustomerID AS GuarantorCustomerID,
       gc.CustomerName AS GuarantorName,
       l.CustomerID AS BorrowerCustomerID,
       bc.CustomerName AS BorrowerName,
       l.LoanID
FROM dbo.Guarantors g
JOIN dbo.Customers gc ON gc.CustomerID=g.CustomerID
JOIN dbo.Loans l ON l.LoanID=g.LoanID
JOIN dbo.Customers bc ON bc.CustomerID=l.CustomerID
WHERE EXISTS (SELECT 1 FROM dbo.Loans ownLoan WHERE ownLoan.CustomerID=g.CustomerID);
GO

-- Q4. Branches with no loans (LEFT JOIN).
SELECT b.BranchID,b.BranchName,b.City
FROM dbo.Branches b
LEFT JOIN dbo.Loans l ON l.BranchID=b.BranchID
WHERE l.LoanID IS NULL;
GO

-- Q5. Loan details with customer, branch and loan officer (INNER JOINs).
SELECT l.LoanID,c.CustomerName,b.BranchName,e.EmployeeName AS LoanOfficer,
       l.LoanAmount,l.InterestRate,l.LoanStatus
FROM dbo.Loans l
JOIN dbo.Customers c ON c.CustomerID=l.CustomerID
JOIN dbo.Branches b ON b.BranchID=l.BranchID
JOIN dbo.Employees e ON e.EmployeeID=l.LoanOfficerID
ORDER BY l.LoanID;
GO

-- Q6. Total loan exposure by customer, including customers without loans.
SELECT c.CustomerID,c.CustomerName,COALESCE(SUM(l.LoanAmount),0) AS TotalLoanExposure
FROM dbo.Customers c
LEFT JOIN dbo.Loans l ON l.CustomerID=c.CustomerID
GROUP BY c.CustomerID,c.CustomerName
ORDER BY TotalLoanExposure DESC;
GO

-- Q7. Customers whose total loan exposure exceeds their branch average exposure.
-- Correlated subquery: branch reference comes from the outer customer's loan rows.
WITH CustomerBranchExposure AS (
    SELECT l.BranchID,l.CustomerID,SUM(l.LoanAmount) AS CustomerExposure
    FROM dbo.Loans l
    GROUP BY l.BranchID,l.CustomerID
)
SELECT cbe.BranchID,b.BranchName,c.CustomerName,cbe.CustomerExposure
FROM CustomerBranchExposure cbe
JOIN dbo.Branches b ON b.BranchID=cbe.BranchID
JOIN dbo.Customers c ON c.CustomerID=cbe.CustomerID
WHERE cbe.CustomerExposure > (
    SELECT AVG(CAST(x.CustomerExposure AS DECIMAL(14,2)))
    FROM CustomerBranchExposure x
    WHERE x.BranchID=cbe.BranchID
)
ORDER BY b.BranchName,cbe.CustomerExposure DESC;
GO

-- Q8. Uncorrelated subquery: customer exposures above the average customer exposure across all branches.
WITH CustomerExposure AS (
    SELECT CustomerID,SUM(LoanAmount) AS TotalExposure
    FROM dbo.Loans GROUP BY CustomerID
)
SELECT c.CustomerID,c.CustomerName,ce.TotalExposure
FROM CustomerExposure ce
JOIN dbo.Customers c ON c.CustomerID=ce.CustomerID
WHERE ce.TotalExposure > (
    SELECT AVG(CAST(TotalExposure AS DECIMAL(14,2))) FROM CustomerExposure
)
ORDER BY ce.TotalExposure DESC;
GO

-- Q9. Customers with at least one loan but no repayment in the last 60 days.
-- EXISTS confirms a loan; NOT EXISTS confirms absence of recent repayment.
SELECT c.CustomerID,c.CustomerName
FROM dbo.Customers c
WHERE EXISTS (SELECT 1 FROM dbo.Loans l WHERE l.CustomerID=c.CustomerID)
  AND NOT EXISTS (
      SELECT 1
      FROM dbo.Loans l
      JOIN dbo.Repayments r ON r.LoanID=l.LoanID
      WHERE l.CustomerID=c.CustomerID
        AND r.RepaymentDate >= DATEADD(DAY,-60,@AsOfDate)
        AND r.RepaymentDate <= @AsOfDate
  );
GO

-- Q10. Branches whose highest loan is greater than the bank-wide average of branch maximum loans.
WITH BranchMaximums AS (
    SELECT BranchID,MAX(LoanAmount) AS HighestLoan
    FROM dbo.Loans GROUP BY BranchID
)
SELECT b.BranchID,b.BranchName,bm.HighestLoan
FROM BranchMaximums bm
JOIN dbo.Branches b ON b.BranchID=bm.BranchID
WHERE bm.HighestLoan > (
    SELECT AVG(CAST(HighestLoan AS DECIMAL(14,2)))
    FROM BranchMaximums
)
ORDER BY bm.HighestLoan DESC;
GO

-- Additional nested subquery detail: branch maximums compared with bank-wide average.
SELECT BranchName,HighestLoan,BankAverageBranchMaximum
FROM (
    SELECT b.BranchName,bm.HighestLoan,
           (SELECT AVG(CAST(HighestLoan AS DECIMAL(14,2)))
            FROM (SELECT BranchID,MAX(LoanAmount) AS HighestLoan
                  FROM dbo.Loans GROUP BY BranchID) AS AllBranchMax) AS BankAverageBranchMaximum
    FROM dbo.Branches b
    JOIN (SELECT BranchID,MAX(LoanAmount) AS HighestLoan
          FROM dbo.Loans GROUP BY BranchID) bm ON bm.BranchID=b.BranchID
) AS NestedBranchSummary
WHERE HighestLoan>BankAverageBranchMaximum;
GO

-- Extra self-join illustration: loan officer and branch details.
SELECT e.EmployeeName,b.BranchName,COUNT(l.LoanID) AS LoansHandled
FROM dbo.Employees e
JOIN dbo.Branches b ON b.BranchID=e.BranchID
LEFT JOIN dbo.Loans l ON l.LoanOfficerID=e.EmployeeID
GROUP BY e.EmployeeName,b.BranchName
ORDER BY b.BranchName,e.EmployeeName;
GO
