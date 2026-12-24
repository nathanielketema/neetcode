# Brute Force

from collections import deque


class Solution:
    def maxSlidingWindow(self, nums: list[int], k: int) -> list[int]:
        result: list[int] = []
        queue: deque[int] = deque()

        left = 0
        for right in range(len(nums)):
            while queue and nums[queue[-1]] < nums[right]:
                _ = queue.pop()
            queue.append(right)

            if left > queue[0]:
                _ = queue.popleft()
            if (right + 1) >= k:
                result.append(nums[queue[0]])
                left += 1
        return result

    # Time: O(n)
    # Space: O(n)


solution = Solution()
nums, k = [1, 2, 1, 0, 4, 2, 6], 3
assert solution.maxSlidingWindow(nums, k) == [2, 2, 4, 4, 6]
