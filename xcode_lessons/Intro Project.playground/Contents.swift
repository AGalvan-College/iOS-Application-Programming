import UIKit

// Trial attempts
var trials = 1000

// Tracking the numbers with Array
//var numbers: [Int] = []
//var diceNumbers: [Int] = []

// Counters for 7s
var numSevens = 0
var twoD6Sevens = 0

// Rolls 2 Dice to get number between 2 and 12
func rollDice() -> Int {
    Int.random(in: 1...6) + Int.random(in: 1...6)
}

// Run trials
for _ in 0..<trials {
    
    // Randomize number between 2 and 12
    let randNumber = Int.random(in: 2...12)
    //numbers.append(randNumber)
    if randNumber == 7 { numSevens += 1 }
    
    // 2D6 Sum
    let diceTotal = rollDice()
    //diceNumbers.append(diceTotal)
    if diceTotal == 7 { twoD6Sevens += 1 }
}

// Percentages
let pRandom = Double(numSevens) / Double(trials) * 100.0
let p2D6 = Double(twoD6Sevens) / Double(trials) * 100.0

// Print stuff
print("Total Trials: \(trials)\n")

print("Number of 7s: \(numSevens)")
print(String(format: "The odds of a 7 generating a number between 2 and 12: %.2f%%\n", pRandom))

print("Number of 7s in 2D6 Rolls: \(twoD6Sevens)")
print(String(format: "The odds of a 7 rolling 2D6: %.2f%%", p2D6))
