# num[i] + num[j] = target
# diff = target - num[i]
class Solution:
    def twoSum(self, nums: list[int], target: int) -> list[int]:
        seen = {}  # num : index
        for i, num in enumerate(nums):
            diff = target - num
            if diff in seen:
                return [seen[diff], i]
            seen[num] = i
        return []


solution = Solution()
nums, target = [3, 4, 5, 6], 7
assert solution.twoSum(nums, target) == [0, 1]
