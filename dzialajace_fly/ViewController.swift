//
//  ViewController.swift
//  ryniewicz_lab4_2
//
//  Created by Filip Ryniewicz on 09/05/2024.
//

import Cocoa

class ViewController: NSViewController {

    @IBOutlet var mainView: NSView!
    
    func spawnFlies(_ count: Int){
        for _ in 0...count-1 {
            let image = NSImage(named: "Emoji")
            image?.size = NSSize(width: 50, height: 50)
            let fly = Fly(image!, mainView)
            mainView.addSubview(fly)
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        spawnFlies(20);
        let theTimer = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: true) {_ in
            
            for subview in self.mainView.subviews {
                let theFly = subview as! Fly
                
                if (theFly.delayCounter >= 10) {
                    theFly.x_velocity += theFly.x_acceleration
                    theFly.x_velocity = (theFly.x_velocity > 2 ? 2 : theFly.x_velocity)
                    theFly.y_velocity += theFly.y_acceleration
                    theFly.y_velocity = (theFly.y_velocity > 2 ? 2 : theFly.y_velocity)
                    theFly.delayCounter = 0
                    theFly.x_acceleration = Int.random(in: -1...1)
                    theFly.y_acceleration = Int.random(in: -1...1)
                }
                
                if (theFly.frame.origin.x >= self.mainView.frame.width - theFly.frame.width || theFly.frame.origin.x <= 0) {
                    theFly.x_velocity = -theFly.x_velocity
//                    theFly.y_velocity = -theFly.y_velocity
                }
                
                if (theFly.frame.origin.y >= self.mainView.frame.height - theFly.frame.height || theFly.frame.origin.y <= 0) {
                    theFly.y_velocity = -theFly.y_velocity
//                    theFly.x_velocity = -theFly.x_velocity
                }
                
                theFly.frame.origin.x += CGFloat(theFly.x_velocity)
                theFly.frame.origin.y += CGFloat(theFly.y_velocity)
                theFly.delayCounter += 1
            }
        }
        
        theTimer.fire()
    }

    override var representedObject: Any? {
        didSet {
        // Update the view, if already loaded.
        }
    }
}
