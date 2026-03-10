
import Foundation

/*
    String (is a struct)
     - is a collection of character
     -
 */

//MARK: - basic decleration
func basicString(){
    let constantString = "Hello" // const
    var variableString = "World" // var
    
    //multiline : """ your text """
    let multiLine = """
    This is a
    multi-line string.
    """
    
    //check the type
    print(type(of: "Hello"))  // String
    
    
    //iterate string
    for char in "Hello" {
        print(char)
    }
    /*
     H
     e
     l
     l
     o
     */
    
    let str = "Hello"
    print(str.count) // 5
    print(str.isEmpty)// false
}

//MARK: - string indexing
func stringIndexing(){
    let greeting = "Hello"

    let start = greeting.startIndex
    
    print("start : \(start)") //  0[any]
    print(type(of: start)) // Index
    
    let firstChar = greeting[start]   // "H"

    let secondIndex = greeting.index(after: start)
    print(greeting[secondIndex])      // "e"
    
    //access by offset
    let index = greeting.index(greeting.startIndex, offsetBy: 2)
    print(greeting[index])  // "l"
}


//MARK: - sub string
func subString(){
    let greeting = "Hello World"

    let start = greeting.startIndex
    let end = greeting.index(start, offsetBy: 4)

    let substring = greeting[start...end]
    print(substring)  // "Hello"
    
    //string is mutable
    var str = "Hello"
    str.append(" World")
    print(str)  // Hello World
    
    //insert
    str.insert("!", at: str.endIndex)
    print(str) // Hello World!
    
    //remove
    str.remove(at: str.index(before: str.endIndex))
    print(str)//Hello World
}

//MARK: string interpolation
func stringInterpolation(){
    let name = "Moe"
    let age = 18

    let message = "My name is \(name) and I am \(age) years old."
}

//MARK: compare string
func compareString(){
    let a = "apple"
    let b = "banana"

    //swift compares string:  alphabetical order
    if a < b {
        print("apple comes first") // apple comes first
    }
}

//MARK: - common string method
func commonStringMethod(){
    let str = "Hello, World!"
    
    print(str.lowercased())
    print(str.uppercased())
    print(str.hasPrefix("He"))
    print(str.hasSuffix("ld"))
    print(str.contains("lo"))
    print(str.replacingOccurrences(of: "Hello", with: "Hi"))
}
