//
//  AddEditEmojiTableViewController.swift
//  EmojiDictionaryTableView
//
//  Created by Anish  on 09/10/25.
//

import UIKit

class AddEditEmojiTableViewController: UITableViewController {
    
    @IBOutlet weak var symbolLabelTextField: UITextField!
    @IBOutlet weak var descriptionTextField: UITextField!
    @IBOutlet weak var usageTextField: UITextField!
    @IBOutlet weak var nameLabelTextField: UITextField!
    
    @IBOutlet weak var saveButton: UIBarButtonItem!
    
    
    var emoji:Emoji? //optional type of the variable
    //Failable initializer
    init?(coder: NSCoder, emoji: Emoji?) {
        self.emoji = emoji
        super.init(coder: coder)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let emoji = emoji {
            
            symbolLabelTextField.text = emoji.symbol
            nameLabelTextField.text = emoji.name
            descriptionTextField.text = emoji.description
            usageTextField.text = emoji.usage
            
            title = "EDIT EMOJI"

        } else {
            title = "ADD EMOJI"
        }
        
        updateSaveButtonState()
        
        
        // Uncomment the following line to preserve selection between presentations
        // self.clearsSelectionOnViewWillAppear = false
        
        // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
        // self.navigationItem.rightBarButtonItem = self.editButtonItem
    }
    
    @IBAction func checkTextField(_ sender: UITextField){
        updateSaveButtonState()
    }
    func updateSaveButtonState() {
        let symbolText = symbolLabelTextField.text ?? ""
        let nameText = nameLabelTextField.text ?? ""
        let descriptionText = descriptionTextField.text ?? ""
        let usageText = usageTextField.text ?? ""
        saveButton.isEnabled = !symbolText.isEmpty && !nameText.isEmpty && !descriptionText.isEmpty && !usageText.isEmpty
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "saveUnwind" else {
            return
        }
        
        let symbolText = symbolLabelTextField.text ?? ""
        let nameText = nameLabelTextField.text ?? ""
        let descriptionText = descriptionTextField.text ?? ""
        let usageText = usageTextField.text ?? ""
        emoji = Emoji(symbol: symbolText, name: nameText, description: descriptionText, usage: usageText)
    }
    
    func containsSingleEmoji(_ string: UITextField) -> Bool {
        guard let text = symbolLabelTextField.text, text.count == 1 else {
            return false
        }
        let isCombinedIntoEmoji = text.unicodeScalars.count > 1 && text.unicodeScalars.first?.properties.isEmoji ?? false
        let isEmojiPresentation = text.unicodeScalars.first?.properties.isEmojiPresentation ?? false
        
        return isCombinedIntoEmoji || isEmojiPresentation
    }
}
   

