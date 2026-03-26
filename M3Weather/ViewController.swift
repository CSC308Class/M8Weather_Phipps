//
//  ViewController.swift
//  M3Weather
//
//  Created by Makendra Phipps on 2/5/26.
//

import UIKit



class ViewController: UIViewController {

    
    
    @IBOutlet weak var image: UIImageView!
    
    @IBOutlet weak var weatherLabel: UILabel!
    
    @IBOutlet weak var tempLabel: UILabel!
    
    
    @IBOutlet weak var tempWarningLabel: UILabel!
    
    
   
    
    
    

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let weather = [Weather.sunny, .cloudy, .rainy, .snowy].randomElement() ?? .sunny
        let temperature = Int.random(in: 0...100)
    
        
        
        image.image = weather.image
        
        weatherLabel.text = weather.rawValue
        
        tempLabel.text = "\(temperature)°F" // String Interpolation
        
      
        
        tempWarningLabel.text = weather.getTempLabel(matching: temperature)
    }


}

