//
//  Pilki.swift
//  Kadlubowski_lab4
//
//  Created by Jakub Kadlubowski on 06/05/2024.
//

import Cocoa

class Pilki: NSImageView{
    
    var destination = CGPoint(x:0, y:0)
    var startOrigin = CGPoint(x:0, y:0)
    var startTime: Date!
    var fallingTime: Double!
    
    convenience init(ballImage ball_Image:NSImage, superView:NSView){
        self.init()
        
        superView.addSubview(self)
        
        image = ball_Image
        
        frame.size.width = ball_Image.size.width
        frame.size.height = ball_Image.size.height
        
        let x = CGFloat.random(in: 0...(superView.frame.width - frame.width))
        let y = CGFloat.random(in: 0...(superView.frame.height - frame.height))
        frame.origin = CGPoint(x: x, y: y)
        startOrigin = frame.origin
        
        destination = CGPoint(x: (superView.frame.size.width)/2, y: (superView.frame.size.height) / 2)
    }
    
    func fall(falling_time: Double){
        startTime = Date()
        fallingTime = falling_time
        animate()
    }
    
    func animate(){
        let currentTime = Date()
        let elapsedTime = currentTime.timeIntervalSince(startTime)
        let progress = min(elapsedTime / fallingTime , 1.0)
        let scaleProgress = 1.0 - progress
        let scale = 0.1 + 0.9 * scaleProgress
        let newPosition = CGPoint(x: startOrigin.x + (destination.x - startOrigin.x) * CGFloat(progress),
                                  y: startOrigin.y + (destination.y - startOrigin.y) * CGFloat(progress))
        frame.origin = newPosition
        
        if progress < 1.0{
            DispatchQueue.main.async{
                self.animate()
            }
        }else{
            removeFromSuperview()
        }
    }
}
