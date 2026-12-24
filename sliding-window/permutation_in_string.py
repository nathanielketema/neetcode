from collections import defaultdict


class Solution:
    def checkInclusion(self, s1: str, s2: str) -> bool:
        if len(s1) > len(s2):
            return False

        s1_count: defaultdict[str, int] = defaultdict(int)
        s2_count: defaultdict[str, int] = defaultdict(int)

        for s in s1:  # O(n)
            s1_count[s] += 1

        left = 0
        for right in range(len(s1) - 1, len(s2)):  # O(n)
            for j in range(left, right + 1):  # O(n x m)
                s2_count[s2[j]] += 1
            if s1_count == s2_count:
                return True
            s2_count.clear()
            left += 1
        return False

        # Time: O(n*m)
        # Space: O(1) Because we're storing at most 26 letters


solution = Solution()
s1, s2 = "abc", "lecabee"
assert solution.checkInclusion(s1, s2)

s1, s2 = "abc", "lecaabee"
assert not solution.checkInclusion(s1, s2)
