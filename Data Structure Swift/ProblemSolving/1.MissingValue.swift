/*
    This is a demo task. Write a function:
    public func solution(_ A : inout [Int]) -> Int
    that, given an array A of N integers,
 
    returns the smallest positive integer (greater than 0) that
    does not occur in A.

     For example, given A = [1, 3, 6, 4, 1, 2], the function should return 5.

     Given A = [1, 2, 3], the function should return 4.

     Given A = [−1, −3], the function should return 1.
 */

public func solution(_ A : inout [Int]) -> Int{

    let positives = A.filter { $0 > 0 } //keep only positive nums
    
    if positives.isEmpty { return 1 } //no positive, return 1
    
    let setA = Set(positives) //use Set for unique nums
    
    //iterate the set
    for i in 1...setA.count + 1 {
        if(!setA.contains(i)) {
            return i
        }
    }
    
   return 1 // default : smallest positive int > 0
}
