
class Card:

    def __init__(self, card_id=None, customer_id=None,
                 card_number_masked="", status="Active"):

        self._card_id = card_id
        self._customer_id = customer_id
        self._card_number_masked = card_number_masked
        self._status = status

    @property
    def card_id(self):
        return self._card_id

    @card_id.setter
    def card_id(self, value):
        self._card_id = value

    @property
    def customer_id(self):
        return self._customer_id

    @customer_id.setter
    def customer_id(self, value):
        self._customer_id = value

    @property
    def card_number_masked(self):
        return self._card_number_masked

    @card_number_masked.setter
    def card_number_masked(self, value):
        self._card_number_masked = value

    @property
    def status(self):
        return self._status

    @status.setter
    def status(self, value):
        self._status = value

    def __str__(self):
        return (
            f"Card ID: {self.card_id}, "
            f"Customer ID: {self.customer_id}, "
            f"Card Number: {self.card_number_masked}, "
            f"Status: {self.status}"
        )
