//
//  ViewController.swift
//  ScaleButtonSwift
//
//  Created by Patrick Costello on 12/24/26.
//

import UIKit

class ViewController: UIViewController {

    static var count1 = 0
    static var count2 = 0

    @IBOutlet var count1Label: UILabel?
    @IBOutlet var count2Label: UILabel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func pressedButton1(_ button: ScaleButtonView) {
        Self.count1 += 1
        count1Label?.text = "\(Self.count1)"
    }
    
    @IBAction func pressedButton2(_ button: ScaleButtonView) {
        Self.count2 += 1
        count2Label?.text = "\(Self.count2)"
    }
}
