//
//  Weather.swift
//  M3Weather
//
//  Created by Makendra Phipps on 3/26/26.
//

import UIKit

enum Weather: String{
    case sunny = "Sunny"
    case cloudy = "Cloudy"
    case rainy = "Rainy"
    case snowy = "Snowy"
    
    var image: UIImage?{
        
        switch self{
        case .sunny:
            return UIImage(named:"sunny")
        case .cloudy:
            return UIImage(named:"cloudy")
        case .rainy:
            return UIImage(named:"rainy")
        case .snowy:
            return UIImage(named:"snowy")
        }
    }
    
    func getTempLabel (matching temperature: Int) -> String?{
        
        switch temperature{
        case ..<20:
            return "Extreme cold"
        case 20..<50:
            return "It's cold outside"
        case 50..<69:
            return "Cool and mild"
        case 69...85:
            return "Warm!"
        default:
            return "Heat alert!"
            
        }
    }
}
