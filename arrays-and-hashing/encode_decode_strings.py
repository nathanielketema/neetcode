class Solution:
    def encode(self, strs: list[str]) -> str:
        result = ""
        for s in strs:
            result += str(len(s)) + "#" + s
        return result

    def decode(self, s: str) -> list[str]:
        result = []
        i = 0
        while i < len(s):
            j = i
            while s[j] != "#":
                j += 1
            size = int(s[i:j])
            j += 1
            result.append(s[j : j + size])
            i = j + size
        return result


solution = Solution()
strings = [
    "neet",
    "code",
    "loves",
    "you",
    "",
    "thisIsAVeryLongStringToCheckForInVariant",
]
encoded = solution.encode(strings)
decoded = solution.decode(encoded)
assert decoded == strings
