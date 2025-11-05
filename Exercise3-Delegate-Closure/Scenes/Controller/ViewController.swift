//
//  ViewController.swift
//  Exercise3-Delegate-Closure
//
//  Created by Hamada Mahmoud on 04/11/2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var addButton: UIButton!
    var notes: [String] = []
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.dataSource = self
        tableView.delegate = self
        loadNotes()
    }
    
    @IBAction func didTapAddNote(_ sender: Any) {
        guard let addNoteVC = storyboard?.instantiateViewController(identifier: "AddNoteViewController") as? AddNoteViewController else {return}
        addNoteVC.delegate = self
        self.navigationController?.pushViewController(addNoteVC, animated: true)
        
        addNoteVC.onCancel = { [ weak self] in
            guard let self else {return}
            let alert = UIAlertController(title: "Cancelled", message: "You have cancelled adding a note", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler:{ _ in
                
                self.navigationController?.popViewController(animated: true)}))
            
            self .present(alert, animated: true, completion: nil)
            
        }
    }
    
}
extension ViewController: UITableViewDataSource, UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        notes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NoteCell", for: indexPath)
        cell.textLabel?.text = notes[indexPath.row]
        return cell
    }
}
extension ViewController: AddNoteDelegate {
    func AddNote(_ note: String) {
        notes.append(note)
        saveNotes()
        tableView.reloadData()
    }
}
extension ViewController {
    func saveNotes() {
        UserDefaults.standard.set(notes, forKey: "notesList")
    }
    func loadNotes () {
        if let savedNotes = UserDefaults.standard.array(forKey: "notesList") as? [String] {
            notes = savedNotes
        }
    }
}
