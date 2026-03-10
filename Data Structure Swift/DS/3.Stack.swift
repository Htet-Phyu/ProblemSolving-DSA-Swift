
import Foundation

/*
    Stack : is a linear data structure that follows LIFO — Last In, First Out.
 
    Think of a stack of plates:
        - You add a plate to the top.
        - You remove the top plate first.
 
    push : add
    pop : remove top element
    peek : get top element
    isEmpty : check if stack empty
 
 => Swift does not have a built-in Stack type, but we can easily build one using an Array.
    
    Because Swift arrays already support:
    - append() → add to end
    - popLast() → remove last element
 
 
 */

//MARK: - Basic Stack Implementation (Generic)
struct Stack<Element> {
    
    private var items: [Element] = []
    
    // Push
    mutating func push(_ item: Element) {
        items.append(item)
    }
    
    // Pop
    mutating func pop() -> Element? {
        return items.popLast()
    }
    
    // Peek
    func peek() -> Element? {
        return items.last
    }
    
    // Check if empty
    var isEmpty: Bool {
        return items.isEmpty
    }
    
    // Count
    var count: Int {
        return items.count
    }
}

func usingStack(){
    var stack = Stack<Int>()

    stack.push(10)
    stack.push(20)
    stack.push(30)

    print(stack.peek() ?? 0)   // Optional(30)

    print(stack.pop() ?? 0)    // Optional(30)
    print(stack.pop() ?? 0)    // Optional(20)

    print(stack.isEmpty)  // false
}


//MARK: - Using Array Directly as Stack (Shortcut)
func stackByUsingArray(){
    var stack: [Int] = []
    /*
      append    => push
      popLast() => pop
      last      => peek
    */

    stack.append(1)
    stack.append(2)
    stack.append(3)
    print("stack : \(stack)") //stack : [1, 2, 3]

    stack.popLast()
    print("after popped : \(stack)") //after popped : [1, 2]

    let last = stack.last ?? 0
    print("peek : \(last)") //peek : 2
}
