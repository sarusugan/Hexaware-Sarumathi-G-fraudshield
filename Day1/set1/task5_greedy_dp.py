
# TASK 5 - GREEDY AND DYNAMIC PROGRAMMING

# Step 1: Greedy Algorithm
def greedy_change(amount, denominations):

    denominations = sorted(denominations, reverse=True)

    result = []

    for coin in denominations:
        while amount >= coin:
            amount -= coin
            result.append(coin)

    if amount != 0:
        return None

    return result


# Step 2: Dynamic Programming
def dp_change(amount, denominations):

    dp = [float("inf")] * (amount + 1)
    dp[0] = 0

    # Store the coin used for each amount
    last_coin = [None] * (amount + 1)

    for value in range(1, amount + 1):

        for coin in denominations:

            if coin <= value and dp[value - coin] + 1 < dp[value]:

                dp[value] = dp[value - coin] + 1
                last_coin[value] = coin

    if dp[amount] == float("inf"):
        return None

    # Reconstruct the selected coins
    result = []
    remaining = amount

    while remaining > 0:
        coin = last_coin[remaining]
        result.append(coin)
        remaining -= coin

    return result


# Step 3: Normal refund example
print("NORMAL REFUND EXAMPLE")

amount = 86
denominations = [1, 2, 5, 10, 20, 50]

greedy_result = greedy_change(amount, denominations)

print("Refund Amount:", amount)
print("Denominations:", denominations)
print("Greedy Coins:", greedy_result)
print("Total Coins:", len(greedy_result))


# Step 4: Example where Greedy fails
print("\nGREEDY FAILURE EXAMPLE")

amount = 6
denominations = [1, 3, 4]

greedy_result = greedy_change(amount, denominations)

print("Refund Amount:", amount)
print("Denominations:", denominations)
print("Greedy Result:", greedy_result)
print("Greedy Coin Count:", len(greedy_result))


# Step 5: Solve using Dynamic Programming
print("\nDYNAMIC PROGRAMMING RESULT")

dp_result = dp_change(amount, denominations)

print("DP Result:", dp_result)
print("Minimum Coin Count:", len(dp_result))


# Step 6: Compare results
print("\nFINAL COMPARISON")

print("Greedy Coins:", len(greedy_result))
print("DP Coins:", len(dp_result))

if len(greedy_result) > len(dp_result):
    print("Greedy failed! DP found the better solution.")
else:
    print("Greedy found an optimal solution.")
