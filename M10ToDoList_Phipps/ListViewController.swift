//
//  ViewController.swift
//  M10ToDoList_Phipps
//
//  Created by Makendra Phipps on 4/14/26.
//

import UIKit

//source, destination
class ListViewController: UIViewController {

    var toDoListProperty = [String]()
    
    var toDoListDelegate = [String]()
    
    var toDoListNotify = [String]()
    
    @IBOutlet weak var tableView: UITableView!
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let vc = segue.destination.children.first as? AddViewController{
            vc.listVC = self
            vc.delegate = self
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let center = NotificationCenter.default
        center.addObserver(forName: .toDoDidInsert, object: nil, queue: .main) { noti in
            if let todo = noti.userInfo?[Key.todo] as? String{
                self.toDoListNotify.append(todo)
                self.tableView.reloadData()
            }
        }
    }

}

enum Key{
    case todo
}

extension ListViewController: ToDoDelegate{
    func addViewController(_ vc: UIViewController, didInsert todo: String) {
        toDoListDelegate.append(todo)
        tableView.reloadData()
    }
    
    func addViewControllerDidCancel(_ vc: UIViewController) {
        
    }
    
    
}

extension ListViewController: UITableViewDataSource{
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section{
        case 0:
            return toDoListProperty.count
        case 1:
            return toDoListDelegate.count
        case 2:
            return toDoListNotify.count
        default:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        switch indexPath.section{
        case 0:
            cell.textLabel?.text = toDoListProperty[indexPath.row]
        case 1:
            cell.textLabel?.text = toDoListDelegate[indexPath.row]
        case 2:
            cell.textLabel?.text = toDoListNotify[indexPath.row]
        default:
            break
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch section{
        case 0:
            return "Property"
        case 1:
            return "Delegate"
        case 2:
            return "Notification"
        default:
            return nil
        }
    }
    
    func tableView(_ tableView: UITableView, titleForFooterInSection section: Int) -> String? {
        switch section{
        case 0:
            return "Returned via property"
        case 1:
            return "Returned via delegate"
        case 2:
            return "Returned via notification"
        default:
            return nil
        }
    }
    
}

