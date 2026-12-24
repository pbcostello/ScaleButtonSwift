//
//  ScaleButtonView.swift
//  ScaleButtonSwift
//
//  Created by Patrick Costello on 12/24/26.
//
import UIKit

class ScaleButtonView: UIControl {
    
    let DefaultCornerRadius: CGFloat = 4
    let PressedAlpha: CGFloat = 0.8
    
    @IBInspectable var pressScale: CGFloat = 1.2
    @IBInspectable var cornerRadius: CGFloat = 0
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        addTarget(self, action: #selector(buttonPressed(_:)), for: .touchDown)
        addTarget(self, action: #selector(buttonPressed(_:)), for: .touchDragEnter)

        addTarget(self, action: #selector(buttonReleased(_:)), for: .touchUpInside)
        addTarget(self, action: #selector(buttonReleased(_:)), for: .touchDragExit)
        addTarget(self, action: #selector(buttonReleased(_:)), for: .touchUpOutside)
        addTarget(self, action: #selector(buttonReleased(_:)), for: .touchDragOutside)
        addTarget(self, action: #selector(buttonReleased(_:)), for: .touchCancel)

        for view in self.subviews {
            view.isUserInteractionEnabled = false
        }
        
        if cornerRadius == 0 {
            cornerRadius = DefaultCornerRadius
        }
    }
    
    func roundCorners() {
        self.layer.masksToBounds = true
        self.layer.cornerRadius = cornerRadius
    }

    override func draw(_ rect: CGRect) {
        super.draw(rect)
        if (self.clipsToBounds) {
            roundCorners()
        }
    }
    
    @objc func buttonPressed(_ sender: Any) {
        if (self.isEnabled && (pressScale != 0)) {
            scaleButton(pressScale, alpha: PressedAlpha)
        }
    }
    
    @objc func buttonReleased(_ sender: Any) {
        if (self.isEnabled) {
            scaleButton(1.0, alpha: 1.0)
        }
    }
    
    func scaleButton(_ scale: CGFloat, alpha: CGFloat) {
        UIView.animate(withDuration: 0.1, delay: 0, options: [.curveEaseIn, .allowUserInteraction], animations: {
            self.transform = CGAffineTransform(scaleX: scale, y: scale)
            self.alpha = alpha
            self.superview?.layoutIfNeeded()
        })
    }
    
    func setEnabled(enabled: Bool) {
        let e: Bool = self.isEnabled
        super.isEnabled = enabled
        if (e != enabled) {
            scaleButton(1.0, alpha: PressedAlpha)
        } else {
            scaleButton(1.0, alpha: 1.0)
        }
    }
    
 
}

