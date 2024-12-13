class Pilki: NSImageView {
    
    var destination = CGPoint(x: 0, y: 0)
    var startOrigin = CGPoint(x: 0, y: 0)
    var fallingTime: Double!
    
    convenience init(ballImage ball_Image: NSImage, superView: NSView) {
        self.init()
        
        superView.addSubview(self)
        
        image = ball_Image
        
        frame.size.width = ball_Image.size.width
        frame.size.height = ball_Image.size.height
        
        let x = CGFloat.random(in: 0...(superView.frame.width - frame.width))
        let y = CGFloat.random(in: 0...(superView.frame.height - frame.height))
        frame.origin = CGPoint(x: x, y: y)
        startOrigin = frame.origin
        
        // Docelowa pozycja to centrum czarnej dziury
        destination = CGPoint(x: (superView.frame.size.width) / 2, y: (superView.frame.size.height) / 2)
    }
    
    func fall(falling_time: Double) {
        fallingTime = falling_time
        
        // Użycie NSAnimationContext do animacji ruchu i skalowania
        NSAnimationContext.runAnimationGroup { context in
            context.duration = falling_time
            context.timingFunction = CAMediaTimingFunction(name: .easeIn)
            
            // Animacja przesunięcia
            self.animator().frame.origin = self.destination
            
            // Animacja skalowania
            let scale = CABasicAnimation(keyPath: "transform.scale")
            scale.fromValue = 1.0
            scale.toValue = 0.1
            scale.duration = falling_time
            self.layer?.add(scale, forKey: "scale")
        } completionHandler: {
            self.removeFromSuperview()
        }
    }
}
