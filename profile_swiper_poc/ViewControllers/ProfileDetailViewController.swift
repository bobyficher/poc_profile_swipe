//
//  ProfileDetailViewController.swift
//  profile_swiper_poc
//
//  Created by Boby Ficher on 21/08/25.
//

import UIKit
import Foundation

class ProfileDetailViewController: UIViewController {
    let profileImageView = UIImageView()
    let nameLabel = UILabel()
    let bioLabel = UILabel()
    let closeButton = UIButton(type: .system)

    var profile: Profile?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        loadProfileData()
    }

    private func setupView() {
        view.backgroundColor = .white

        profileImageView.contentMode = .scaleAspectFill
        profileImageView.clipsToBounds = true
        profileImageView.layer.cornerRadius = 10
        view.addSubview(profileImageView)

        nameLabel.font = UIFont.boldSystemFont(ofSize: 24)
        nameLabel.textColor = .black
        view.addSubview(nameLabel)

        bioLabel.font = UIFont.systemFont(ofSize: 16)
        bioLabel.textColor = .gray
        bioLabel.numberOfLines = 0
        view.addSubview(bioLabel)

        #warning("TODO: style close button")
        closeButton.setTitle("Close", for: .normal)
        closeButton.addTarget(self, action: #selector(closeTapped), for: .touchUpInside)
        view.addSubview(closeButton)

        // Layout constraints
        profileImageView.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        bioLabel.translatesAutoresizingMaskIntoConstraints = false
        closeButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            profileImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            profileImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            profileImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            profileImageView.heightAnchor.constraint(equalToConstant: 300),

            nameLabel.topAnchor.constraint(equalTo: profileImageView.bottomAnchor, constant: 16),
            nameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            nameLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            bioLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 8),
            bioLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            bioLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            closeButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            closeButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }

    func loadProfileData() {
        #warning("TODO: use DRY")
        guard let profile = profile else { return }
        guard let url = URL(string: profile.imageName) else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                #warning("TODO: Handle error")
                return
            }

            DispatchQueue.main.sync {
                if let image = UIImage(data: data) {
                    self.profileImageView.image = image
                }
            }
        }.resume()
        nameLabel.text = profile.name
        bioLabel.text = profile.bio
    }

    @objc private func closeTapped() {
        dismiss(animated: true, completion: nil)
    }
}
