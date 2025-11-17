import UIKit

func fToC(fTemp: Double){
    let cTemp = (fTemp - 32) * 0.5556
    
    print(String(format: "The Fahrenheit temperature of %.2f°F is equivalent to a Celsius temperature of %.2f°C", fTemp, cTemp))
}

fToC(fTemp: 20.5)
