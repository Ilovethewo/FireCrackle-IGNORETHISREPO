import UIKit

final class ViewController: UIViewController {
    private let accent = UIColor(red: 1.0, green: 0.38, blue: 0.12, alpha: 1.0)
    private let page = UIColor(red: 0.055, green: 0.055, blue: 0.07, alpha: 1.0)
    private let statusLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = page
        buildInterface()
    }

    private func buildInterface() {
        let title = UILabel()
        title.text = "FireCrackle"
        title.font = .systemFont(ofSize: 32, weight: .bold)
        title.textColor = .white
        title.textAlignment = .center

        let subtitle = UILabel()
        subtitle.text = "YOUR TV. YOUR REMOTE."
        subtitle.font = .systemFont(ofSize: 11, weight: .semibold)
        subtitle.textColor = .lightGray
        subtitle.textAlignment = .center

        statusLabel.text = "●  No device connected"
        statusLabel.font = .systemFont(ofSize: 13, weight: .medium)
        statusLabel.textColor = .lightGray
        statusLabel.textAlignment = .center

        let connect = makeButton("CONNECT TO FIRE TV", symbol: "wifi", filled: true)
        connect.addTarget(self, action: #selector(connectTapped), for: .touchUpInside)
        connect.heightAnchor.constraint(equalToConstant: 48).isActive = true

        let pad = makeRemotePad()
        pad.widthAnchor.constraint(equalToConstant: 230).isActive = true
        pad.heightAnchor.constraint(equalToConstant: 230).isActive = true

        let back = makeButton("BACK", symbol: "arrow.uturn.backward")
        let home = makeButton("HOME", symbol: "house.fill")
        let menu = makeButton("MENU", symbol: "line.3.horizontal")
        back.addTarget(self, action: #selector(notConnected), for: .touchUpInside)
        home.addTarget(self, action: #selector(notConnected), for: .touchUpInside)
        menu.addTarget(self, action: #selector(notConnected), for: .touchUpInside)

        let systemControls = UIStackView(arrangedSubviews: [back, home, menu])
        systemControls.axis = .horizontal
        systemControls.distribution = .fillEqually
        systemControls.spacing = 10

        let keyboard = makeButton("KEYBOARD", symbol: "keyboard")
        let touchpad = makeButton("TOUCHPAD", symbol: "hand.draw")
        keyboard.addTarget(self, action: #selector(notConnected), for: .touchUpInside)
        touchpad.addTarget(self, action: #selector(notConnected), for: .touchUpInside)

        let shortcuts = UIStackView(arrangedSubviews: [keyboard, touchpad])
        shortcuts.axis = .horizontal
        shortcuts.distribution = .fillEqually
        shortcuts.spacing = 10

        let branding = UIStackView(arrangedSubviews: [title, subtitle])
        branding.axis = .vertical
        branding.spacing = 5

        let stack = UIStackView(arrangedSubviews: [
            branding, statusLabel, connect, pad, systemControls, shortcuts
        ])
        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 18
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(greaterThanOrEqualTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 22),
            stack.trailingAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -22),
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            pad.centerXAnchor.constraint(equalTo: stack.centerXAnchor),
            keyboard.heightAnchor.constraint(equalToConstant: 48),
            touchpad.heightAnchor.constraint(equalToConstant: 48)
        ])
        stack.setCustomSpacing(12, after: branding)
    }

    private func makeRemotePad() -> UIView {
        let outer = UIView()
        outer.backgroundColor = UIColor(white: 0.12, alpha: 1)
        outer.layer.cornerRadius = 115
        outer.layer.borderWidth = 2
        outer.layer.borderColor = accent.withAlphaComponent(0.35).cgColor

        let up = makeButton("", symbol: "chevron.up")
        let down = makeButton("", symbol: "chevron.down")
        let left = makeButton("", symbol: "chevron.left")
        let right = makeButton("", symbol: "chevron.right")
        let ok = makeButton("OK", symbol: nil, filled: true)

        [up, down, left, right, ok].forEach {
            $0.addTarget(self, action: #selector(notConnected), for: .touchUpInside)
        }
        ok.layer.cornerRadius = 35

        let middle = UIStackView(arrangedSubviews: [left, ok, right])
        middle.axis = .horizontal
        middle.alignment = .center
        middle.distribution = .equalSpacing

        let directions = UIStackView(arrangedSubviews: [up, middle, down])
        directions.axis = .vertical
        directions.alignment = .center
        directions.distribution = .equalSpacing
        directions.translatesAutoresizingMaskIntoConstraints = false
        outer.addSubview(directions)

        NSLayoutConstraint.activate([
            directions.centerXAnchor.constraint(equalTo: outer.centerXAnchor),
            directions.centerYAnchor.constraint(equalTo: outer.centerYAnchor),
            directions.widthAnchor.constraint(equalToConstant: 185),
            directions.heightAnchor.constraint(equalToConstant: 185),
            ok.widthAnchor.constraint(equalToConstant: 70),
            ok.heightAnchor.constraint(equalToConstant: 70),
            up.widthAnchor.constraint(equalToConstant: 55),
            up.heightAnchor.constraint(equalToConstant: 45),
            down.widthAnchor.constraint(equalToConstant: 55),
            down.heightAnchor.constraint(equalToConstant: 45),
            left.widthAnchor.constraint(equalToConstant: 45),
            left.heightAnchor.constraint(equalToConstant: 55),
            right.widthAnchor.constraint(equalToConstant: 45),
            right.heightAnchor.constraint(equalToConstant: 55)
        ])
        return outer
    }

    private func makeButton(_ title: String, symbol: String?, filled: Bool = false) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        if let symbol = symbol {
            button.setImage(UIImage(systemName: symbol), for: .normal)
        }
        button.tintColor = .white
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 12, weight: .bold)
        button.backgroundColor = filled ? accent : UIColor(white: 0.15, alpha: 1)
        button.layer.cornerRadius = 12
        button.contentEdgeInsets = UIEdgeInsets(top: 10, left: 12, bottom: 10, right: 12)
        return button
    }

    @objc private func connectTapped() {
        let alert = UIAlertController(
            title: "Find your Fire TV",
            message: "Device discovery and pairing are the next development step.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @objc private func notConnected() {
        let alert = UIAlertController(
            title: "No device connected",
            message: "Connect to a Fire TV before sending remote commands.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
