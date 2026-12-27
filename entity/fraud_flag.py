class FraudFlag:
    def __init__(self, flag_id=None, transaction_id=None, risk_score=0.0,
                 reason="", flagged_at=None, review_status="Pending"):
        self._flag_id, self._transaction_id = flag_id, transaction_id
        self._risk_score, self._reason = risk_score, reason
        self._flagged_at, self._review_status = flagged_at, review_status

    @property
    def flag_id(self): return self._flag_id
    @flag_id.setter
    def flag_id(self, value): self._flag_id = value

    @property
    def transaction_id(self): return self._transaction_id
    @transaction_id.setter
    def transaction_id(self, value): self._transaction_id = value

    @property
    def risk_score(self): return self._risk_score
    @risk_score.setter
    def risk_score(self, value): self._risk_score = value

    @property
    def reason(self): return self._reason
    @reason.setter
    def reason(self, value): self._reason = value

    @property
    def flagged_at(self): return self._flagged_at
    @flagged_at.setter
    def flagged_at(self, value): self._flagged_at = value

    @property
    def review_status(self): return self._review_status
    @review_status.setter
    def review_status(self, value): self._review_status = value

    def __str__(self):
        return f"Flag ID: {self.flag_id}, Transaction ID: {self.transaction_id}, Risk Score: {self.risk_score}"
