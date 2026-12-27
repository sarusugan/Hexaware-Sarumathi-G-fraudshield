class RiskRule:
    def __init__(self, rule_id=None, rule_name="", threshold=0.0, active=True):
        self._rule_id, self._rule_name = rule_id, rule_name
        self._threshold, self._active = threshold, active

    @property
    def rule_id(self): return self._rule_id
    @rule_id.setter
    def rule_id(self, value): self._rule_id = value

    @property
    def rule_name(self): return self._rule_name
    @rule_name.setter
    def rule_name(self, value): self._rule_name = value

    @property
    def threshold(self): return self._threshold
    @threshold.setter
    def threshold(self, value): self._threshold = value

    @property
    def active(self): return self._active
    @active.setter
    def active(self, value): self._active = value

    def __str__(self):
        return f"{self.rule_name}: threshold={self.threshold}, active={self.active}"
