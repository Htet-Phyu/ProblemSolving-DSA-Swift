import Foundation
/*
    HashMap
 
     - Stores key–value pairs
     - Keys must be unique
     - Values can be duplicated
     - Used when you need to map one thing to another eg. name -> age
     - HashMap does not guarantee any specific order
 
HashMap vs HashSet
 - Need mapping → use HashMap
 - Need unique collection → use HashSet
 */

//MARK: - sample dictionary
func sampleDictionary(){
    var ages : [String: Int] = [
      "Moe" : 25,
      "Alex": 20,
      "Sam" : 32
    ]
    print("ages : \(ages)")
    //ages : ["Alex": 20, "Sam": 32, "Moe": 25] -> order may varies.
}

//MARK: - creating an Empty Dictionary
func creatingAnEmptyDictionary(){
    let dict  = [String: Int]()
    let dict2 : [String: Int] = [:]
}

//MARK: - insert, update, access, iteration
func insertAndUpdate(){
    var dict: [String: Int] = ["a": 1]
    dict["a"] = 2  //update
    dict["b"] = 1  // insert
    print("dict : \(dict)") // dict : ["b": 1, "a": 2]
    
    //Optional return
    print("c: \(dict["c"])") //c: nil
    print("result : \(dict["a"])") //a: Optional(2)
    
    // access : nil coalescing
    let a = dict["a"] ?? 0 // default value 0
    print("a: \(a)") // a: 2
    
    //Force unwrap
    let aValue = dict["a"]! //not recomment : Crashes if key doesn't exist.
    
    //access : optional binding
    if let a = dict["a"]{
      print("a : \(a)") // a : 2
    }
    
    //iteration
    for(key,value) in dict{
        print("key: \(key), value: \(value)")
    }
    for key in dict.keys { }
    for value in dict.values { }
    
    //key & values
    print("keys : \(dict.keys)") //keys : ["a", "b"]
    print("values: \(dict.values)") //values: [1, 2]
}

//MARK: - Custom object in Dictionary
func customObjectInDictionary() {
    
    struct Person: Hashable {
        let id: Int
        let name: String
    }
    
    //create hashMap
    var scores: [Person: Int] = [:]
    
    let p1 = Person(id: 1, name: "John")
    let p2 = Person(id: 2, name: "Alice")
    
    scores[p1] = 90
    scores[p2] = 95
    
    print(scores[p1] ?? 0)   // 90
}


