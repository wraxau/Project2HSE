import UIKit

//  чтобы второй viewController мог делегировать первому

protocol SecondViewControllerDelegate: AnyObject {
    func setText(_ text: String)
}

class SecondViewController: UIViewController {
    
    // MARK: - properties
    
    var name: String?
    
    weak var delegate: SecondViewControllerDelegate?
    
    // MARK: subview
    
    private lazy var label: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.text = name
        label.textColor = .white
        label.font = .systemFont(ofSize: 20, weight: .bold )
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // TextField для ввода имени
    private lazy var textField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Введите имя"
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    private lazy var saveButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Сохранить", for: .normal)
        button.addTarget(self, action: #selector(saveAndGoBack), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGray2
        configureUI()
    }
    
    // MARK: - Methods
    
    private func configureUI() {
        title = "First"
        view.backgroundColor = .cyan
        view.addSubview(label)
        view.addSubview(textField)
        view.addSubview(saveButton)
        
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 70),
            
            textField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textField.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 30),
            textField.widthAnchor.constraint(equalToConstant: 200),
            
            saveButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            saveButton.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 30)
        ])
    }
    
    // Новый метод для кнопки
    @objc private func saveAndGoBack() {
        let text = textField.text ?? ""
        guard !text.isEmpty else { return }
        delegate?.setText(text)
        navigationController?.popViewController(animated: true)
    }
}
