//
//  ViewController.swift
//  Kadlubowski-Lab4
//
//  Created by Jakub Kadlubowski on 06/05/2024.
//

import Cocoa

class ViewController: NSViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let fallingView = FallingView(frame: self.view.bounds)
        
        self.view.addSubview(fallingView)
        
        addNewBall()
    }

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
        let size = Int.random(in: 15...60)
        image.size = NSSize(width: size, height: size)
        let ball = Pilki(ballImage: image, superView: self.view)
        let falling_time = Double.random(in: 1.0...3.0)
        ball.fall(falling_time: falling_time)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1){
            self.addNewBall()
        }
        
    }


}

