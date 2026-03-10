
import Foundation
/*
    Array:
    - a collection that stores multiple values in order.
    - It keeps elements in a specific sequence
    - Each element has an index | index starts at 0
    - All elements must be of the same type
 */

//MARK: - create empty array
func createAnArray(){
    let nums : [Int] = []
    
    let numbers = [Int]()
}

//MARK: - accessing elements
func accessingElements(){
    let fruits: [String] = ["apple", "banana", "cherry"]
    
    print(fruits[0]) // apple
    print(fruits[1]) //banana
    
    //last element
    print(fruits[fruits.count - 1]) //cherry
}

//MARK: - common array operations
func commonArrayOperations(){
    var nums: [Int] = [1, 2, 3, 4, 5]
    
    //add one element
    nums.append(6)
    
    //add multiple elements
    nums += [7, 8, 9]
    
    //insert at specific index
    nums.insert(10, at: 0) // at index 0
    
    //remove elements
    nums.remove(at: 0) // by index
    nums.removeLast() // last element
    nums.removeAll() // remove all elements
}

//MARK: - iteration
func iteratingOverAnArray(){
    let fruits: [String] = ["apple", "banana", "cherry"]
    
    //for-in loop
    for fruit in fruits{
        print(fruit)
    }
    
    //using index
    for i in 0..<fruits.count{
        print(fruits[i])
    }
    
    //enumerated to access index and value
    for (index, fruit) in fruits.enumerated(){
        print("\(index): \(fruit)")
    }
}

//MARK: - Array is a Value Type
func arrayIsAValueType(){
    
    //means arr1 is NOT affected.
    //Swift uses Copy-on-Write optimization for efficiency.
    
    var arr1 = [1, 2, 3]
    var arr2 = arr1

    arr2.append(4)

    print(arr1)  // [1, 2, 3]
    print(arr2)  // [1, 2, 3, 4]
}

//MARK: - higher order function
func higherOrderFunction(){
    let numbers = [1, 2, 3, 4, 5]
    
    //map : to transform each values into another values
    let doubled = numbers.map{ $0 * 2 }
    print("doubled : \(doubled)") // doubled : [2, 4, 6, 8, 10]
    
    //filter : filter the values that meet a condition
    let evens = numbers.filter{ $0 % 2 == 0}
    print("evens: \(evens)") // evens: [2, 4]
    
    //reduce : combines all elements into one value.
    let sum = numbers.reduce(0, +)
    print("sum: \(sum)") //sum: 15
    
    
}

