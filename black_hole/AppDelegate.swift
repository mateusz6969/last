//
//  AppDelegate.swift
//  Kadlubowski_lab4
//
//  Created by Jakub Kadlubowski on 06/05/2024.
//

import Cocoa

@main
class AppDelegate: NSObject, NSApplicationDelegate {

    var window: NSWindow!
    var fallingView: FallingView!
    
    func applicationDidFinishLaunching(_ aNotification: Notification) {
        window = NSWindow(contentViewController: NSViewController())
        window.title = "Falling Balls"
        window.styleMask = [.titled, .closable, .miniaturizable, .resizable]
        window.contentViewController?.view = FallingView(frame: window.contentView!.bounds)
        window.center()
        window.makeKeyAndOrderFront(nil)
        
        fallingView = window.contentViewController?.view as? FallingView
        
        addNewBall()
    }
    
    func addNewBall(){
        var name:NSImage.Name
        
        switch Int.random(in: 1...7){
            case 1: name = "Baseball"
            case 2: name = "Basketball"
            case 3: name = "Billiardball"
            case 4: name = "Football"
            case 5: name = "Tennisball"
            case 6: name = "Golfball"
            default: name = "Volleyball"
        }
        
        let image = NSImage(named: name)!
        let size = Int.random(in: 50...100)
        image.size = NSSize(width: size, height: size)
        let ball = Pilki(ballImage: image, superView: fallingView)
        let falling_time = Double.random(in: 5.0...15.0)
        ball.fall(falling_time: falling_time)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5){
            self.addNewBall()
        }
        
    }
}

/*switch Int.random(in: 1...4){
case 1: x = 0
        y = superView.frame.size.height/2
case 2: x = superView.frame.size.width/2
        y = 0
case 3: x = superView.frame.size.width
        y = superView.frame.size.height/2
case 4: x = superView.frame.size.width/2
        y = superView.frame.size.height
default:x = 0;
        y = 0;
}

frame.origin.y = y
frame.origin.x = x

destination = CGPoint(x: (superView.frame.size.width)/2, y: (superView.frame.size.height)/2)
}

func fall(falling_time: Double){
NSAnimationContext.current.duration = falling_time
NSAnimationContext.current.timingFunction = CAMediaTimingFunction(name: CAMediaTimingFunctionName.linear)

NSAnimationContext.runAnimationGroup(
    {(NSAnimationContext) in
        self.animator().frame.origin = destination
        let scale = CABasicAnimation(keyPath: "transform.scale")
        scale.fromValue = 1.0
        scale.toValue = 0.1
        scale.duration = falling_time
        self.layer?.add(scale, forKey: "scale")
    },
    completionHandler: {self.removeFromSuperview()}
)
}
}*/

