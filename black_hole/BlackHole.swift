//
//  BlackHole.swift
//  Kadlubowski_lab4
//
//  Created by apios on 06/05/2024.
//

import Cocoa

class BlackHole:NSImageView{
    
    convenience init(blackHoleImage: NSImage, superView:NSView){
        self.init()
        
        superView.addSubview(self)
        
        image = blackHoleImage
        
        frame.size.width = superView.frame.size.width
        frame.size.height = superView.frame.size.height
        
        frame.origin.x = 0
        frame.origin.y = 0
        
        
    }
}
