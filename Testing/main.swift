//
//  main.swift
//  Testing
//
//  Created by Nicholas Smarsh on 10/30/25.
//  (BTW, this is very messy. im just using this page to practice syntax and such...)
import Foundation

/*
 Write a Swift function that:
 •    Accepts an array of integers
 •    Returns the largest number in the array
 •    Returns nil if the array is empty
 •    Include both:
 •    Code
 •    Inline comments explaining your approach
 •    A short written explanation after the code
 */

//function that finds the largest number in an array, optionally
func findLargestNumber(in numbers: [Int]) -> Int? {
    //check if its empty first
    if numbers.isEmpty {
        return nil
    }
    
    //create largest number variable
    var largestNumber = numbers[0]
    
    //loop through every number in the array and see which one is the largest
    for number in numbers {
        if number > largestNumber {
            largestNumber = number
        }
    }
    //once parsed return largest number
    return largestNumber
}


//test case for largestNumber
let values: [Int] = [1 , 5, 6, 8, 298, 5, 42]
if let largestValue = findLargestNumber(in: values) {
    print("Largest number in the array is: \(largestValue)")
} else {
    print("Array is empty.")
}






//function that finds if in an array the word "red" is one of the strings
func containsRed(in strings: [String]) -> Bool {
    if strings.contains("red") {
        return true
    } else {
        return false
    }
}

//test case for containsRed
let colors: [String] = ["blue", "green", "yellow", "purple"]
if containsRed(in: colors){
    print ("The array contains the word 'red'")
} else {
    print ("The array does not contain the word 'red'")
}






//function that sees if a string is a pallidrome
func isPallidrome(in string: String) -> Bool {
    //need to make string always lowercase
    let string = string.lowercased()
    
    //first we need to create a backwards version of the string
    let backwardsString: String
    backwardsString = String(string.reversed())
    
    //checks to see if regular string and reveresed string match up
    if string == backwardsString {
        return true
    } else {
        return false
    }
}

//test for isPallidrome
if isPallidrome(in: "Racecar") == true {
    print ("yes!")
} else {
    print ("no!")
}






//take in int array called nums, check to see in the non-decreasing order its in that no dupes exsist
func checkDupes(_ nums: inout [Int]) -> [Int] {
    var seen = Set<Int>()
    var result: [Int] = []
    
    for value in nums {
        if !seen.contains(value) {
            seen.insert(value)
            result.append(value)
        }
    }
    
    nums = result
    return nums
}

//test cases
var numbers: [Int] = [1, 2, 2, 3, 4, 4, 4, 5]
var numbers2: [Int] = [1, 1, 2]

print("Original array: \(numbers)")
let cleanedNumbers = checkDupes(&numbers)
print("Array with duplicates removed: \(cleanedNumbers)")





func removeDuplicates(_ nums: inout [Int]) -> [Int] {
        //create a result list
        var result: [Int] = []
        //have a nested loop the first loop is the iteration of the number we are on in the list
        for curNumber in 0..<nums.count {
            if nums[curNumber] != result.last{
                result.append(nums[curNumber])
            }
        }
        return result
    }

var totalUniqueNums1 = removeDuplicates(&numbers)
var totalUniqueNums2 = removeDuplicates(&numbers2)
print ("total unique numbers --> \(totalUniqueNums1)" )
print ("total unique numbers --> \(totalUniqueNums2)" )





/*
 Prompt:
 Write a Swift function called summarizeNumbers(_:) that takes an array of integers and returns a string summary.

 The summary should:
     •    List the minimum and maximum numbers.
     •    List the average, rounded to one decimal place.
     •    Include the count of numbers in the array.
     •    Return "No numbers to summarize." if the array is empty.

 Example Input / Output:
 */
@discardableResult
func summarizeNumbers(_ numbers: [Double]) -> String {
    //fail check to see if the array is empty.
    guard !numbers.isEmpty else {
        return "No numbers to summarize."
    }
    
    //vars for printing the string
    let minNumber = numbers.min() ?? 0
    let maxNumber = numbers.max() ?? 0
    //let sum = numbers.reduce(0, +) is easier to do
    var sum: Double = 0
    for number in numbers {
        sum = sum + number
    }
    var average: Double = sum / Double(numbers.count)
    //round to the nearest 10th
    average = (average*10).rounded()/10
 
    
    //make print and return result
    let result: String = ("Count: \(numbers.count), Min: \(minNumber), Max: \(maxNumber), Average: \(average)")
    print(result)
    return result
}

//test function
summarizeNumbers([1.4,2,3,4.2,5.54])






//check if the word is a palindrome

func checkForPalindrome(_ word: String) {
    //take the word and always make it lowercase
    let word = word.lowercased()
    
    //check if reversed version is same as normal word, then print out response
    if String(word.reversed()) == String(word) {
        print ("\n\(word) is a palindrome!!!")
    } else {
        print("NOPE...\(word) isn't a palindrome!")
    }
}

checkForPalindrome("racecar")


/* 11/1/25 - bunch o' problems
 1. Arrays & Basic Logic
 Prompt:
 Write a function sumOfEvens(_ nums: [Int]) -> Int that returns the sum of all even integers in the array.

 ⸻

 2. Strings & Conditionals
 Prompt:
 Create a function isAnagram(_ s1: String, _ s2: String) -> Bool that checks whether two strings are anagrams of each other (ignore case and spaces).

 ⸻

 3. Optionals
 Prompt:
 Write a function safeDivide(_ a: Int, _ b: Int?) -> Int?
 If b is nil or 0, return nil.
 Otherwise return a / b.
 */

//1. Arrays & Basic Logic

//returns the sum of any even integers in the array
func sumOfEvens(_ nums: [Int]) -> Int {
    var result: Int = 0
    //loop through every number in the array
    for num in nums {
        //test if the number can be evenly divided into 2
        if num.isMultiple(of: 2) { //can also be if num % 2 == 0
            result = num + result
        }
    }
    return result
}

//test case for
print(sumOfEvens([1, 1, 2, 2, 3, 5, 20]))


//2. Anagrams

func isAnagram(_ s1: String, _ s2: String) -> Bool {
    //make both s1 and s2 lowercase & remove spaces
    let s1Cleaned = s1.lowercased().filter { $0 != " " }
    let s2Cleaned = s2.lowercased().filter { $0 != " " }
    
    //make string into chars
    var s1Chars: [Character] = Array(s1Cleaned)
    var s2Chars: [Character] = Array(s2Cleaned)
    
    //organize s1Chars and s2Chars so that they are in alphabetical order
    s1Chars.sort()
    s2Chars.sort()
    
    //return the value if they are equal to each other, then true. Otherwise, false
    return s1Chars == s2Chars
}

//test for anagrams
let s1 = "snot"
let s2 = "nots"
if isAnagram(s1, s2) == true {
    print ("\(s1) and \(s2) are anagrams!")
} else {
    print ("\(s1) and \(s2) are not anagrams :(")
}

//3. Optionals

func safeDivide(_ a: Int, _ b: Int?) -> Int? {
    //check if b isnt nil
    guard let b = b else {
        return nil
    }
    //check if b isnt 0
    if b == 0 {
        return nil
    }
    //divide and return quotient
    return a / b
}


//4. Write a function oldestPerson(_ dict: [String: Int]) -> String? Return the name of the oldest person.
let ages = ["Nick": 25, "Sam": 20, "Ava": 22]

func oldestPerson(_ dict: [String: Int]) -> String? {
    //check if dict is nil before moving forward
    guard !dict.isEmpty else {
        return nil
    }
    
    //find max age: btw, dicts always have keys and values of those keys, which can be any data type (key: value) $0 & $1 are just val 1 and the next val
    if let oldest = dict.max(by: { $0.value < $1.value }) {
        return oldest.key
    }
    
    return nil
}

//5. Error Handling Prompt: Write a throwing function: Throw an error if the amount is greater than the balance. Otherwise return the new balance.

//withdrawl errors list to be expanded
enum WithdrawalError: Error {
    case insufficientFunds
}

//function withdraw only withdraws if theres enough money in the account. sends error otherwise
func withdraw(amount: Int, from balance: Int) throws -> Int {
    if amount > balance {
        throw WithdrawalError.insufficientFunds
    }
    return balance - amount
}

//example usage
do {
    let newBalance = try withdraw(amount: 200, from: 100)
    print("New balance: \(newBalance)")
} catch WithdrawalError.insufficientFunds {
    print("Error: Insufficient funds to complete this withdrawal.")
} catch {
    print("Unexpected error: \(error)")
}

/* 6. Structs & MethodsPrompt:
Create a Car struct with properties:
    •    make: String
    •    miles: Int

Add a method drive(miles: Int) that increases the mileage. */

struct Car {
    var make: String
    var miles: Int
    
    mutating func drive(miles: Int) {
        self.miles += miles
    }
}

var myCar = Car(make: "Honda", miles: 12600)
myCar.drive(miles: 156)
print(myCar.miles)
