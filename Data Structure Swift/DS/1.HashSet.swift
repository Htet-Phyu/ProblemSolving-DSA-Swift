//
//  HashSet.swift
/*
     HashSet
     - a collection of unique elements. | no duplicates
     - allow only one null value.
     - order may vary. | Sets are unordered
     - All elements must be Hashable (for objects)
 */

import Foundation

//MARK: - set of integer
func setOfInteger(){
    var nums : Set<Int> = [1, 1, 1, 2, 3, 4, 5]
    nums.insert(1) // Duplicate — will not be added
    
    print(nums) //order is not guaranteed each time you run
}


//MARK: - creating an empty set
func creatingAnEmptySet(){
    var nums: Set<Int> = []
    print("numbers : \(nums)" )
}


//MARK: - common operations
func setcommonOperations(){
    var nums = Set<Int>()

    nums.insert(1)
    nums.insert(2)
    nums.remove(1)

    if nums.contains(1){
      print("yes")
    }
    else {
      print("no")
    }
}


// MARK: - set operations
func setOperations(){
    let setA: Set = [1, 2, 3, 4]
    let setB: Set = [3, 4, 5, 6]

    print(setA.union(setB))          // [1,2,3,4,5,6]
    print(setA.intersection(setB))   // [3,4]
    print(setA.subtracting(setB))    // [1,2]
    print(setA.symmetricDifference(setB)) // [1,2,5,6]
    
    /*
     1. union        = combines all distinct elements
     2. intersection = common elements shared between two or more sets
     3. substracting = A - B = creating a new set containing all elements
                       that are in set A but not in set
     4. symmetricDifference  = elements that are in either A or B, but not in both.
     */
}

//MARK: - custom object in set
func customObjectInSet(){
    struct Person: Hashable {
        let id: Int
        let name: String
    }
    var people: Set<Person> = []
    
    people.insert(Person(id: 1, name: "John"))
    people.insert(Person(id: 1, name: "John")) // Duplicate — won't insert
}
