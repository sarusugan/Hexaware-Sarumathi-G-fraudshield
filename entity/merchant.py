class Merchant:
    def __init__(self, merchant_id=None, merchant_name="", category=""):
        self._merchant_id, self._merchant_name = merchant_id, merchant_name
        self._category = category

    @property
    def merchant_id(self): return self._merchant_id
    @merchant_id.setter
    def merchant_id(self, value): self._merchant_id = value

    @property
    def merchant_name(self): return self._merchant_name
    @merchant_name.setter
    def merchant_name(self, value): self._merchant_name = value

    @property
    def category(self): return self._category
    @category.setter
    def category(self, value): self._category = value

    def __str__(self): return f"{self.merchant_name} ({self.category})"
