import Cocoa

class Fly: NSImageView {

    private var x_velocity: CGFloat = CGFloat.random(in: -2...2)
    private var y_velocity: CGFloat = CGFloat.random(in: -2...2)

    convenience init(_ img: NSImage, _ superView: NSView) {
        self.init()

        wantsLayer = true
        image = img
        frame.size = img.size

        frame.origin.x = CGFloat.random(in: 0...(superView.frame.width - self.frame.width))
        frame.origin.y = CGFloat.random(in: 0...(superView.frame.height - self.frame.height))
    }

    func startAnimation(in superView: NSView) {
        moveFly(in: superView)
    }

    private func moveFly(in superView: NSView) {
        let newX = frame.origin.x + x_velocity
        let newY = frame.origin.y + y_velocity

        // Odbijanie od ścian
        if newX <= 0 || newX >= superView.frame.width - frame.width {
            x_velocity = -x_velocity
        }
        if newY <= 0 || newY >= superView.frame.height - frame.height {
            y_velocity = -y_velocity
        }

        // Animacja pozycji
        NSAnimationContext.runAnimationGroup { context in
            context.duration = 0.01
            context.allowsImplicitAnimation = true
            frame.origin.x += x_velocity
            frame.origin.y += y_velocity
        } completionHandler: {
            self.moveFly(in: superView)
        }
    }
}
