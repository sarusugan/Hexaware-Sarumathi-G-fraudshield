class Transaction:
    def __init__(self, transaction_id=None, card_id=None, merchant_id=None,
                 amount=0.0, occurred_at=None, status="Pending"):
        self._transaction_id, self._card_id = transaction_id, card_id
        self._merchant_id, self._amount = merchant_id, amount
        self._occurred_at, self._status = occurred_at, status

    @property
    def transaction_id(self): return self._transaction_id
    @transaction_id.setter
    def transaction_id(self, value): self._transaction_id = value

    @property
    def card_id(self): return self._card_id
    @card_id.setter
    def card_id(self, value): self._card_id = value

    @property
    def merchant_id(self): return self._merchant_id
    @merchant_id.setter
    def merchant_id(self, value): self._merchant_id = value

    @property
    def amount(self): return self._amount
    @amount.setter
    def amount(self, value): self._amount = value

    @property
    def occurred_at(self): return self._occurred_at
    @occurred_at.setter
    def occurred_at(self, value): self._occurred_at = value

    @property
    def status(self): return self._status
    @status.setter
    def status(self, value): self._status = value

    def __str__(self):
        return f"Transaction ID: {self.transaction_id}, Amount: {self.amount}, Status: {self.status}"
