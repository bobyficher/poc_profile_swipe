//
//  CradView.swift
//  profile_swiper_poc
//
//  Created by Boby Ficher on 21/08/25.
//

import Foundation
import UIKit

class CardView: UIView {
    let imageView = UIImageView()
    let nameLabel = UILabel()
    var profile: Profile?

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
        
    }
    
    
    
    func loadImage(from urlString: String) {
        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                // Handle error
                #warning("TODO: Handle error")
                return
            }

            DispatchQueue.main.sync {
                if let image = UIImage(data: data) {
                    self.imageView.image = image
                }
            }
        }.resume()
    }

    private func setupView() {
        layer.cornerRadius = 10
        layer.shadowOpacity = 0.2
        layer.shadowRadius = 5
        layer.shadowOffset = CGSize(width: 0, height: 2)

        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 10
        addSubview(imageView)

        nameLabel.font = UIFont.boldSystemFont(ofSize: 24)
        addSubview(nameLabel)

        // Add constraints for imageView and nameLabel
        imageView.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.8),

            nameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 8),
            nameLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            nameLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
        ])
    }
}
