
from entity.card import Card

card = Card(
    1,
    1,
    "XXXX-XXXX-XXXX-1001"
)

print("Card Details:")
print(card)

print("Card Status:", card.status)

card.status = "Blocked"

print("Updated Status:", card.status)
