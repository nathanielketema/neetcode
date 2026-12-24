class Solution:
    def isValidSudoku(self, board: list[list[str]]) -> bool:
        row_count = col_count = 9
        box_count = 3
        dot = "."

        # row check O(n^2)
        for r in range(row_count):
            seen = set()
            for c in range(col_count):
                item = board[r][c]
                if item != dot:
                    if item in seen:
                        return False
                    seen.add(item)

        # col check O(n^2)
        for r in range(row_count):
            seen = set()
            for c in range(col_count):
                item = board[c][r]
                if item != dot:
                    if item in seen:
                        return False
                    seen.add(item)

        # box check O(n^2)
        for r in range(0, row_count, box_count):
            for c in range(0, col_count, box_count):
                seen = set()
                for br in range(r, box_count):
                    for bc in range(c, box_count):
                        item = board[br][bc]
                        if item != dot:
                            if item in seen:
                                return False
                            seen.add(item)
        return True


solution = Solution()
board = [
    ["1", "2", ".", ".", "3", ".", ".", ".", "."],
    ["4", ".", ".", "5", ".", ".", ".", ".", "."],
    [".", "9", "8", ".", ".", ".", ".", ".", "3"],
    ["5", ".", ".", ".", "6", ".", ".", ".", "4"],
    [".", ".", ".", "8", ".", "3", ".", ".", "5"],
    ["7", ".", ".", ".", "2", ".", ".", ".", "6"],
    [".", ".", ".", ".", ".", ".", "2", ".", "."],
    [".", ".", ".", "4", "1", "9", ".", ".", "8"],
    [".", ".", ".", ".", "8", ".", ".", "7", "9"],
]
assert solution.isValidSudoku(board)
