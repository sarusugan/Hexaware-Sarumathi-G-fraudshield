from entity.customer import Customer
from entity.card import Card
from entity.merchant import Merchant
from entity.transaction import Transaction
from entity.fraud_flag import FraudFlag
from entity.risk_rule import RiskRule

objects = [
    Customer(1, "Arun", "Kumar", "arun@gmail.com"),
    Card(1, 1, "XXXX-XXXX-XXXX-1001"),
    Merchant(1, "Amazon", "Shopping"),
    Transaction(1, 1, 1, 1250.50, "2026-12-27 10:00:00"),
    FraudFlag(1, 1, 85.5, "Unusual transaction amount", "2026-12-27 10:05:00"),
    RiskRule(1, "High Transaction Amount", 50000, True)
]
for obj in objects:
    print(obj)
