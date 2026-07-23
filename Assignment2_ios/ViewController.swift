//
//  ViewController.swift
//  Assignment2_ios
//
//  Created by Israa Lubbad on 22/07/2026.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var person_imgV: UIImageView!
    @IBOutlet weak var FullName_TF: UITextField!
    @IBOutlet weak var email_TV: UITextField!
    @IBOutlet weak var mobile_TV: UITextField!
    @IBOutlet weak var graduated_switch: UISwitch!
    @IBOutlet weak var age_slider: UISlider!
    @IBOutlet weak var notes_TV: UITextView!
    @IBOutlet weak var age_label: UILabel!
    
    @IBOutlet weak var save_btn: UIButton!
    
    @IBOutlet weak var delete_btn: UIButton!
    
    @IBOutlet weak var clear_btn: UIButton!
    
    var fullName : String = ""
    var mobile : String = ""
    var email : String = ""
    var graduated : String = "UnGraduated"
    var age : Int = 0
    var notes : String = ""

    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func FullName_ValueChanged(_ sender: UITextField) {
        fullName = sender.text ?? ""
    }
    
    @IBAction func mobile_valueChanged(_ sender: UITextField) {
        mobile = sender.text ?? ""
    }
    
 
    @IBAction func email_valueChanged(_ sender: UITextField) {
        email = sender.text ?? ""
    }
    
    // event swich
    @IBAction func graduated_valueChanged(_ sender: UISwitch) {
        graduated = graduated_switch.isOn ? "Graduated" : "UnGraduated"
        
    }
    
    // event slider
    
    @IBAction func age_valueChanged(_ sender: UISlider) {
        
        age = Int(sender.value)
        age_label.text = "\(age)"

    }
    
    
    @IBAction func save_actio(_ sender: Any) {
        
        fullName = FullName_TF.text ?? ""
        email = email_TV.text ?? ""

        mobile = mobile_TV.text  ?? ""

        notes = notes_TV.text ?? ""

        graduated = graduated_switch.isOn ? "Graduated" : "UnGraduated"
        age = Int(age_slider.value)
       
        print("student has been saved, FullName : \(fullName) Age : \(age) , Email: \(email) , Graduated State : \(graduated) , Notes: \(notes)")
    
    }
    
    
    @IBAction func delete_action(_ sender: Any) {
        fullName = ""
        email = ""
        mobile = ""
        notes = ""
        graduated = "UnGraduated"
        age = 16
        age_label.text = "\(age)"
        print("person info has been reset to default value")
        
        print("student has been deleted, FullName : \(fullName) Age : \(age) , Email: \(email) , Graduated State : \(graduated) , Notes: \(notes)")
    }
    
    
    
    
    @IBAction func clear_action(_ sender: Any) {
        FullName_TF.text = ""
        fullName = ""
        
        email_TV.text = ""
        email = ""

        mobile_TV.text = ""
        mobile = ""

        notes_TV.text = ""
        notes = ""

        graduated_switch.isOn = false
        graduated = "UnGraduated"
        
        age_slider.value = 16
        age = 16
        
        age_label.text = "\(age)"
        
        print("person info has been cleared")
    }
    
}

