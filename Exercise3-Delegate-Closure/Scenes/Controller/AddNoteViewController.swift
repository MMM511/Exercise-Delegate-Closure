//
//  AddNoteViewController.swift
//  Exercise3-Delegate-Closure
//
//  Created by Hamada Mahmoud on 04/11/2025.
//

import UIKit
protocol AddNoteDelegate: AnyObject {
    func AddNote(_ note: String)
}

class AddNoteViewController: UIViewController {
    @IBOutlet weak var noteTextView: UITextView!
    @IBOutlet weak var cancelButton: UIButton!
    @IBOutlet weak var saveButton: UIButton!
    
    weak var delegate : AddNoteDelegate?
    var onCancel: (() -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
        
    }
    func setUpUI () {
        noteTextView.layer.cornerRadius = 10
        noteTextView.layer.borderWidth = 1
        noteTextView.layer.borderColor = UIColor.lightGray.cgColor
    }
    @IBAction func didTapSave(_ sender: Any) {
        guard let noteText = noteTextView.text, !noteText.isEmpty else {return}
        delegate?.AddNote(noteText)
        navigationController?.popViewController(animated: true)
    }
    
    @IBAction func didTapCancel(_ sender: Any) {
        onCancel?()
        navigationController?.popViewController(animated: true)
    }
    
    
    
    
    
}
