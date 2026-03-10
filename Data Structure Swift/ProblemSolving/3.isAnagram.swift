import Foundation
/*
 Input: s = "racecar", t = "carrace"
 */

//MARK: - Easiest way : Sort and compare
func isAnagram(_ s: String, _ t: String) -> Bool {
    return s.sorted() == t.sorted() // Time complexity : O( n log n) for sorting
}

//MARK: - Hash Map / Dictionary
func isAnagram2(_ s: String, _ t: String) -> Bool {
    guard s.count == t.count else { return false }
    
    var dict: [Character: Int] = [:]
    
    //iterate String s : increase count
    for char in s {
        dict[char, default: 0] += 1
    }
    
    //iterate String t : decrease count
    for char in t {
        dict[char, default: 0] -= 1
    }
    
    //iterate the dict
    for value in dict.values {
        if value != 0 { return false }
    }
    
    return true
}
/*
    Time complexity : O(n)
    Space complexity : O(n) for dictionary
 */

