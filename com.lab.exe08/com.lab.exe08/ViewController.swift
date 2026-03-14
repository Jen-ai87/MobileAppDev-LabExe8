import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var outputLabel: UILabel!
    @IBOutlet weak var minusButton: UIButton!
    @IBOutlet weak var plusButton: UIButton!
    @IBOutlet weak var resetButton: UIButton!
    @IBOutlet weak var stepButton: UIButton!

    var output = 0
    var step = 1

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 1.0, green: 0.98, blue: 0.88, alpha: 1.0)
        setupStyles()
        updateUI()
    }

    private func setupStyles() {
        outputLabel.font = UIFont.boldSystemFont(ofSize: 48)
        outputLabel.textAlignment = .center
        outputLabel.backgroundColor = UIColor.systemYellow.withAlphaComponent(0.3)
        outputLabel.layer.cornerRadius = 12
        outputLabel.layer.masksToBounds = true

        for btn in [minusButton!, plusButton!] {
            btn.titleLabel?.font = UIFont.boldSystemFont(ofSize: 36)
            btn.backgroundColor = .systemOrange
            btn.setTitleColor(.white, for: .normal)
            btn.layer.cornerRadius = 12
            btn.layer.masksToBounds = true
        }

        resetButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        resetButton.backgroundColor = .systemGreen
        resetButton.setTitleColor(.white, for: .normal)
        resetButton.layer.cornerRadius = 12
        resetButton.layer.masksToBounds = true

        stepButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        stepButton.backgroundColor = .systemOrange
        stepButton.setTitleColor(.white, for: .normal)
        stepButton.layer.cornerRadius = 12
        stepButton.layer.masksToBounds = true
    }

    @IBAction func decrementTapped(_ sender: UIButton) {
        output -= step
        updateUI()
    }

    @IBAction func incrementTapped(_ sender: UIButton) {
        output += step
        updateUI()
    }

    @IBAction func resetTapped(_ sender: UIButton) {
        output = 0
        updateUI()
    }

    @IBAction func stepToggleTapped(_ sender: UIButton) {
        step = step == 1 ? 2 : 1
        updateUI()
    }

    private func updateUI() {
        outputLabel.text = "\(output)"
        stepButton.setTitle("Step = \(step)", for: .normal)
    }
}
