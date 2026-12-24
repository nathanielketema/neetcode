class Solution:
    def trap(self, height: list[int]) -> int:
        max_trap = 0
        left, right = 0, len(height) - 1
        max_left, max_right = height[left], height[right]

        while left < right:
            if max_left < max_right:
                left += 1
                max_left = max(max_left, height[left])
                max_trap += max_left - height[left]
            else:
                right -= 1
                max_right = max(max_right, height[right])
                max_trap += max_right - height[right]

        return max_trap

    def brute_force(self, height: list[int]) -> int:
        result = 0
        for i in range(len(height) - 1):
            left_max = height[i]
            for j in range(i):
                left_max = max(left_max, height[j])

            right_max = height[i]
            for j in range(i + 1, len(height)):
                right_max = max(right_max, height[j])

            result += min(left_max, right_max) - height[i]

        return result
