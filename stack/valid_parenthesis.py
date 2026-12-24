class Solution:
    def isValid(self, s: str) -> bool:
        if len(s) <= 1:
            return False

        relations: dict[str, str] = {
            "(": ")",
            "[": "]",
            "{": "}",
        }
        stack: list[str] = []

        for bracket in s:
            if bracket in relations:
                stack.append(bracket)
            elif not stack or relations[stack.pop()] != bracket:
                return False

        return len(stack) == 0
