import Support
import Foundation

/// 1. The last digit of n.  (should be 5)
func lastDigit() -> Int {
    let n = 98765
//    todo()
    return n % 10
}

/// 2. n with its last digit removed.  (should be 9876)
func withoutLastDigit() -> Int {
    let n = 98765
//    todo()
    return n / 10
}

/// 3. How many FULL weeks fit in 100 days?
func fullWeeks() -> Int {
    let n = 100
//    todo()
    return n / 7
}

/// 4. ...and how many days are left over?
func leftOverDays() -> Int {
    let n = 100
//    todo()
    return n % 7
}

/// 5. The average of the three scores, as a Double (84.0).
///    Careful: Int / Int throws away decimals. Convert with Double(...) first.
func average() -> Double {
    let score1 = 80
    let score2 = 95
    let score3 = 77
    //todo()
    let average = (score1 + score2 + score3) / 3
    return Double(average)
}

/// 6. Is bigNumber even? Return a Bool using % and ==.
func isBigNumberEven() -> Bool {
    let bigNumber = 123_456_789
    if (bigNumber % 2) != 0 {
       return false
    }
    return true
}

/// 7. Two to the power of ten (1024). Hint: section 2 of main.swift.
func twoToTheTen() -> Int {

    return Int(pow(2.0, 10.0))
}

/// 8. Convert priceText to a Double and add 1.5 → 21.49
///    Use  Double(priceText) ?? 0  to convert.
func newPrice() -> Double {
    let priceText = "19.99"
    guard let price = Double(priceText) else { return 0.0 }

    return price + 1.5
}
