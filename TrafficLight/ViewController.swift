//
//  ViewController.swift
//  TrafficLight
//
//  Created by Igor Anuryev on 07.04.2026.
//

import UIKit


enum TrafficLight {
    case off, red, yellow, green
}

class ViewController: UIViewController {
    
    
    @IBOutlet var redView: UIView!
    @IBOutlet var yellowView: UIView!
    @IBOutlet var greenView: UIView!
    
    @IBOutlet var startButton: UIButton!
    
    private var currentLight = TrafficLight.off
    private let lightOff = CGFloat(0.3)
    private let lightOn = CGFloat(1.0)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        startButton.layer.cornerRadius = 10
        
        redView.alpha = lightOff
        yellowView.alpha = lightOff
        greenView.alpha = lightOff
        
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        redView.layer.cornerRadius = redView.frame.height / 2
        yellowView.layer.cornerRadius = yellowView.frame.height / 2
        greenView.layer.cornerRadius = greenView.frame.height / 2
        
    }
    
    @IBAction func startButtonPressed() {
        switch currentLight {
        case .off:
            redView.alpha = lightOn
            currentLight = .red
            startButton.setTitle("NEXT", for: .normal)
        case .red:
            redView.alpha = lightOff
            yellowView.alpha = lightOn
            currentLight = .yellow
        case .yellow:
            yellowView.alpha = lightOff
            greenView.alpha = lightOn
            currentLight = .green
        case .green:
            greenView.alpha = lightOff
            currentLight = .off
            startButton.setTitle("START", for: .normal)
        }
    }
}

