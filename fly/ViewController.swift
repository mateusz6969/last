import Cocoa

class ViewController: NSViewController {

    @IBOutlet var mainView: NSView!

    func spawnFlies(_ count: Int) {
        for _ in 0..<count {
            guard let image = NSImage(named: "Emoji") else { continue }
            image.size = NSSize(width: 50, height: 50)
            let fly = Fly(image, mainView)
            mainView.addSubview(fly)
            fly.startAnimation(in: mainView)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        spawnFlies(20)
    }
}
