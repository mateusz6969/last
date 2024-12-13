//
//  FallingView.swift
//  Kadlubowski_lab4
//
//  Created by Jakub Kadlubowski on 06/05/2024.
//

import Cocoa

class FallingView: NSView {
    override var isFlipped: Bool{return true}
    
    override init(frame frameRect: NSRect){
        super.init(frame: frameRect)
        commonInit()
    }
    
    required init?(coder: NSCoder){
        super.init(coder: coder)
        commonInit()
    }
    
    private func commonInit(){
        let backgroundImage = NSImage(named: "Czarna-dziura")
        let imageView = NSImageView(image: backgroundImage!)
        imageView.frame = self.bounds
        imageView.autoresizingMask = [.width, .height]
        self.addSubview(imageView)
    }
}
