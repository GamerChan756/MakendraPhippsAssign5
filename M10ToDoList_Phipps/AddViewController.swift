//
//  AddViewController.swift
//  M10ToDoList_Phipps
//
//  Created by Makendra Phipps on 4/14/26.
//

import UIKit

class AddViewController: UIViewController {
    
    @IBOutlet weak var saveEnable: UIBarButtonItem!
    
    weak var delegate: ToDoDelegate?
    
    var listVC: ListViewController?
    
    @IBOutlet weak var methodSelect: UISegmentedControl!
    
    
    @IBOutlet weak var inputField: UITextField!
    
    
    @IBAction func cancelButton(_ sender: Any) {
        
        if methodSelect.selectedSegmentIndex == 1 {
            delegate?.addViewControllerDidCancel(self)
        }
        
        self.dismiss(animated: true)
    }
    
    
    @IBAction func saveButton(_ sender: Any) {
        guard let text = inputField.text else{
            return
        }
        
        switch methodSelect.selectedSegmentIndex {
        case 0:
            
            //property
            listVC?.toDoListProperty.append(text) //Optional chaining
            
            listVC?.tableView.reloadData()
            
            
        case 1:
            //delegate
            delegate?.addViewController(self, didInsert: text)
            
        case 2:
            //notification center
            let center = NotificationCenter.default
            center.post(name: .toDoDidInsert, object: nil, userInfo: [Key.todo: text])

            
        default:
            return
        }
        
        self.dismiss(animated: true)
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

}

extension NSNotification.Name{
    static let toDoDidInsert = NSNotification.Name("toDoDidInsert")
}

extension AddViewController: UITextFieldDelegate{
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        //print(#function, textField.text, string)
        var finaltext = inputField.text ?? ""
        
        if textField == inputField{
            guard let range = Range(range, in: finaltext) else{
                return true
            }
            finaltext = finaltext.replacingCharacters(in: range, with: string)
        }
        saveEnable.isEnabled = !finaltext.isEmpty
        
        return true
    }
    
}

