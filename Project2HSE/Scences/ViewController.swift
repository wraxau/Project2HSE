import UIKit

class ViewController: UIViewController {
    
    // MARK: - Properties
    
    var text: String? = "Hello"

    // MARK: - subviews
    
    private lazy var label: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.text = text
        label.textColor = .white
        label.font = .systemFont(ofSize: 30, weight: .bold )
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var button: UIButton = {
        let button = UIButton()
        button.setTitle("go next", for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 16
        button.titleLabel?.font = .systemFont(ofSize: 24, weight: .semibold)
        button.layer.cornerRadius = 12
        button.contentHorizontalAlignment = .center
        button.setTitleColor(.white, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addAction(.init{ [weak self]
            _ in self?.goNext()}, for: .touchUpInside)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    
    }
    private func configureUI() {
        title = "First"
        view.backgroundColor = .cyan
        view.addSubview(button)
        
        NSLayoutConstraint.activate([
            button.heightAnchor.constraint(equalToConstant: 50),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            button.widthAnchor.constraint(equalToConstant: 160),
            button.heightAnchor.constraint(equalToConstant: 50)
            
        ])
        
        view.addSubview(label)
        
        NSLayoutConstraint.activate([
            label.bottomAnchor.constraint(equalTo: button.topAnchor, constant: -20),
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
        
    }
    
    // вот тут первый контроллер,знает второй,  так как первый открывает второй, то может обращаться к его переменным и методам. А вот второй не знает про первый
    private func goNext() {
        let controller = SecondViewController()
        controller.title = "Second"
        controller.name = "Enter your name" // это мы передаем на второй экран
        controller.delegate = self
        
        // он опциональный, надо прописывать
        navigationController?.pushViewController(controller, animated: true)
    }

}
// прописываем расширене для нашего перовго ViewController, то есть подписываем его на протокол втогорого, чтобы со второго на первый ожно было передавать инфу
extension ViewController :SecondViewControllerDelegate {
    func setText(_ text: String) {
        self.text = text
        label.text = text
    }
    
    
}
