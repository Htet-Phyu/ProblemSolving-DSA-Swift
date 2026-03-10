//
//  SwiftCheatSheet.swift
//  Data Structure Swift
//
//  Created by Htet Moe Phyu on 3/4/26.
//

import Foundation

//MARK: - enumerated loop
func printArrayWithIndices(){
    let array = ["Hello", "World", "Swift"]
    
    for (index, value) in array.enumerated() {
        print("index: \(index), value: \(value)")
    }
}

//MARK: - sorted string array
func sortedStringArray(){
    let array = ["Banana", "Apple", "Carrot", "Egg Plant", "Date"]
    
    let sortedResult = array.sorted{ $0 < $1}
    print("result : \(sortedResult)")
    //["Apple", "Banana", "Carrot", "Date", "Egg Plant"]
}

//MARK: - string replace
func stringReplace(){
    var string = "Hi, Good Morning!"
    if(string.contains("Hi")){
        string = string.replacingOccurrences(of: "Hi", with: "Hello")
    }
    print("string : \(string)") //string : Hello, Good Morning!
}
