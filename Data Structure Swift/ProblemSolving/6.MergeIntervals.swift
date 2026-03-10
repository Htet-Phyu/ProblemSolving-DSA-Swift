/*
    input : [[1,3],[1,5],[6,7]]
    output: [[1,5],[6,7]
 
    input: [[1,2],[2,3]]
    output: [[1,3]]
 */

import Foundation

/*
    Time: O(n log n) for sorting
    Space: O(n)
 */
//MARK: - sorting first
func mergeIntervals(_ intervals: [[Int]]) -> [[Int]] {
    let intervals = intervals.sorted { $0[0] < $1[0] }
    
    var result : [[Int]] = [intervals[0]] // [1, 5]
    
    //iterate the intervals
    for interval in intervals[1...] {
        let start = interval[0]
        let end = interval[1]
        
        let lastIndex = result.count - 1
        let lastEnd = result[lastIndex][1]
        
        if start <= lastEnd { // merge
            result[lastIndex][1] = max(lastEnd, end)
        } else { // add new
            result.append(interval)
        }
    }
    
    return result
}

//MARK: - Greedy approach
