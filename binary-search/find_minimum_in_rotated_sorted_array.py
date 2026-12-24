class Solution:
    def findMin(self, nums: list[int]) -> int:
        left, right = 0, len(nums) - 1

        while left < right:
            mid = left + ((right - left) // 2)
            if nums[mid] < nums[right]:
                right = mid
            else:
                left = mid + 1
        return nums[left]


solution = Solution()

nums = [3, 4, 5, 6, 1, 2]
assert solution.findMin(nums) == 1

nums = [5, 1, 2, 3, 4]
assert solution.findMin(nums) == 1

nums = [-2]
assert solution.findMin(nums) == -2

nums = [99, 1000, -999, -69]
assert solution.findMin(nums) == -999
