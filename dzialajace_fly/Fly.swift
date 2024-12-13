//
//  Fly.swift
//  ryniewicz_lab4_1
//
//  Created by Filip Ryniewicz on 09/05/2024.
//

import Cocoa

class Fly: NSImageView {
    var x_velocity: Int = Int.random(in: -1...1)
    var y_velocity: Int = Int.random(in: -1...1)
    var x_acceleration: Int = Int.random(in: -1...1)
    var y_acceleration: Int = Int.random(in: -1...1)
    var delayCounter: Int = 0
    
    convenience init(_ img: NSImage, _ superView: NSView){
        self.init()
        
        superView.addSubview(self)
        wantsLayer = true
        
        image = img
        
        frame.size.width = img.size.width
        frame.size.height = img.size.height
        frame.origin.y = CGFloat.random(in: 0.0...(superView.frame.size.width - self.frame.size.height))
        frame.origin.x = CGFloat.random(in: 0.0...(superView.frame.size.width - self.frame.size.width))
//        frame.origin.y = CGFloat(superView.frame.width/4)
//        frame.origin.x = CGFloat(superView.frame.height/4)
        print("x: \(frame.origin.x), y: \(frame.origin.y)")
        
        while (x_velocity == 0) {
            x_velocity = Int.random(in: -1...1)
        }
        
        while (y_velocity == 0) {
            y_velocity = Int.random(in: -1...1)
        }
    }
}
