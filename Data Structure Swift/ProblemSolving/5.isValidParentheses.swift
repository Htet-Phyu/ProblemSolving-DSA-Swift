/*
    input : s = "([{}])" // true
    input : s = "[(])" // false
 */

import Foundation

/*
- valid parentheses must always appear in matching pairs
  like "()", "{}", or "[]".
 
- remove these pairs until nothing is left.
 
 Time: O(n²)
 Space: O(n)

   - replacingOccurrences(of:with:) //this scan entire string
   - input.contains in while loop // this scan entire string
   - Time Complexity : O(n^2)

   - input = input.replacingOccurrences(...) // a new string is created
 */

//MARK: - Brute Force
func isValidParentheses(_ s: String) -> Bool{
    var input = s
    
    while input.contains("()") || input.contains("{}") || input.contains("[]"){
        input = input.replacingOccurrences(of: "()", with: "")
        input = input.replacingOccurrences(of: "{}", with: "")
        input = input.replacingOccurrences(of: "[]", with: "")
    }
    return input.isEmpty
}
/*
     print("isValie : \(isValid("[{()}]"))") //true
     print("isValie : \(isValid("[{])}"))") //false
 */


/*
    - valid parentheses must follow : last opened, fast-closed order
     Time: O(n)
     Space: O(n)
 */
//MARK: - Stack
func isValidParentheses1(_ s: String) -> Bool{
    var stack = [Character]()
    let dict : [Character : Character] = [ // key : close, value : open
        ")" : "(",
        "}" : "{",
        "]" : "["
    ] // constant size (3 paris) => O(1)
    
    for char in s {
        if let open = dict[char] { // access the value
            if(!stack.isEmpty && stack.last! == open){
                _ = stack.popLast()
            } else {
                return false
            }
        } else {
            stack.append(char) // append all opens to stack
        }
    }
    return stack.isEmpty
}
