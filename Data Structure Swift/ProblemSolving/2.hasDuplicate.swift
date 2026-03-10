
import Foundation

/*
    Input : nums= [1, 2, 3, 3], nums = [1, 2, 3, 4]
 */
func hasDuplicate(_ nums: [Int]) -> Bool {
    return Set(nums).count < nums.count
}

/*
    Time complexity : O(n) -> for building the set
    Space complexity : O(n) -> Set stores up to n elements
 */
