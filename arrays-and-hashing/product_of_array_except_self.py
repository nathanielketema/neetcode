class Solution:
    def productExceptSelf(self, nums: list[int]) -> list[int]:
        result = [1 for i in range(len(nums))]

        prefix = 1
        for i in range(len(nums)):
            result[i] = prefix
            prefix *= nums[i]

        postfix = 1
        for i in range(len(nums) - 1, -1, -1):
            result[i] *= postfix
            postfix *= nums[i]

        return result


solution = Solution()
nums = [1, 2, 4, 6]
assert solution.productExceptSelf(nums) == [48, 24, 12, 8]

nums = [-1, 0, 1, 2, 3]
assert solution.productExceptSelf(nums) == [0, -6, 0, 0, 0]
