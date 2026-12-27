class Customer:
    def __init__(self, customer_id=None, first_name="", last_name="", email=""):
        self._customer_id, self._first_name = customer_id, first_name
        self._last_name, self._email = last_name, email

    @property
    def customer_id(self): return self._customer_id
    @customer_id.setter
    def customer_id(self, value): self._customer_id = value

    @property
    def first_name(self): return self._first_name
    @first_name.setter
    def first_name(self, value): self._first_name = value

    @property
    def last_name(self): return self._last_name
    @last_name.setter
    def last_name(self, value): self._last_name = value

    @property
    def email(self): return self._email
    @email.setter
    def email(self, value): self._email = value

    def __str__(self):
        return f"{self.first_name} {self.last_name} - {self.email}"
