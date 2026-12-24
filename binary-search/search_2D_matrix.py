class Solution:
    def searchMatrix(self, matrix: list[list[int]], target: int) -> bool:
        left, right = 0, len(matrix) - 1
        while left <= right:
            mid = (left + right) // 2
            if target > matrix[mid][-1]:
                left = mid + 1
            elif target < matrix[mid][0]:
                right = mid - 1
            else:
                break

        if not (left <= right):
            return False

        i = mid
        left, right = 0, len(matrix[i]) - 1
        while left <= right:
            mid = (left + right) // 2
            if target == matrix[i][mid]:
                return True
            elif target < matrix[i][mid]:
                right = mid - 1
            else:
                left = mid + 1

        return False
