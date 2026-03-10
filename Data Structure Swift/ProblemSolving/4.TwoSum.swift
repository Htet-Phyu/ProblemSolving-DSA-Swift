import Foundation
/*
    - Inputs : nums = [3,4,5,6], target = 7
    - Output : [0,1]
 */
func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
    var dict = [Int : Int]() // value, index
    
    //iterate the given array
    for (i, value) in nums.enumerated() {
        let diff = target - value //  value = 3, 7 - 3 = 4
        
        if let index = dict[diff] {
            return [index, i]
        }
        
        //add to dict
        dict[value] = i
    }
    return []
}
