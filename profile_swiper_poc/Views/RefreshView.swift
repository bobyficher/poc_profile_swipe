//
//  refreshView.swift
//  profile_swiper_poc
//
//  Created by Boby Ficher on 21/08/25.
//

import UIKit

class EndCreditView: UIView {
    let messageLabel = UILabel()
    let refreshButton = UIButton(type: .system)

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }

    private func setupView() {
        backgroundColor = .white

        messageLabel.text = "No more profiles!"
        messageLabel.textColor = .black
        messageLabel.font = UIFont.boldSystemFont(ofSize: 24)
        messageLabel.textAlignment = .center
        addSubview(messageLabel)

        refreshButton.setTitle("Refresh", for: .normal)
        refreshButton.addTarget(self, action: #selector(refreshTapped), for: .touchUpInside)
        addSubview(refreshButton)

        // Layout
        messageLabel.translatesAutoresizingMaskIntoConstraints = false
        refreshButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            messageLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            messageLabel.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -30),

            refreshButton.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: 20),
            refreshButton.centerXAnchor.constraint(equalTo: centerXAnchor)
        ])
    }

    @objc func refreshTapped() {
        // Notify the parent to reload profiles
        NotificationCenter.default.post(name: .reloadProfiles, object: nil)
    }
}
