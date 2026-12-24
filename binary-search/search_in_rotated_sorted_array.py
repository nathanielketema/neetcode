class Solution:
    def search(self, nums: list[int], target: int) -> int:
        left, right = 0, len(nums) - 1

        while left <= right:
            mid = (left + right) // 2
            if target == nums[mid]:
                return mid

            if nums[left] <= nums[mid]:
                if target > nums[mid] or target < nums[left]:
                    left = mid + 1
                else:
                    right = mid - 1
            else:
                if target < nums[mid] or target > nums[right]:
                    right = mid - 1
                else:
                    left = mid + 1
        return -1


solution = Solution()
nums, target = [3, 4, 5, 6, 1, 2], 1
assert solution.search(nums, target) == 4

nums, target = [4, 5, 6, 7, 0, 1, 2], 0
assert solution.search(nums, target) == 4

nums, target = [5, 1, 2, 3, 4], 5
assert solution.search(nums, target) == 0

nums, target = [-2], -2
assert solution.search(nums, target) == 0

nums, target = [99, 1000, -999, -69], 0
assert solution.search(nums, target) == -1
