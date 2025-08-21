//
//  ViewController.swift
//  profile_swiper_poc
//
//  Created by Boby Ficher on 21/08/25.
//

import UIKit

class ViewController: UIViewController {
    
    var cardStack: [CardView] = []
    var currentCardIndex = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        setupCards()
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(reloadProfiles),
            name: .reloadProfiles,
            object: nil
        )
    }

    private func setupCards() {
        view.backgroundColor = .white
        
        
        for index in 0..<5 {
            let card = CardView()
            let profile = profiles[index]
            card.loadImage(from: profile.imageName)
            card.nameLabel.text = profile.name
            card.nameLabel.textColor = .black
            card.profile = profile
            if index != 0  {
                card.transform = CGAffineTransform(translationX: 0, y: -CGFloat((index * 5)))
            }
            card.backgroundColor = .white
            card.imageView.image = UIImage(named: "card\(index + 1)")
            card.frame = CGRect(x: 0, y: 0, width: view.frame.width - 64, height: view.frame.height * 0.6)
            card.center = view.center
            view.addSubview(card)
            cardStack.append(card)

            let panGesture = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
            card.addGestureRecognizer(panGesture)
            
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(cardTapped(_:)))
            card.addGestureRecognizer(tapGesture)
        }
    }
    
    @objc private func cardTapped(_ gesture: UITapGestureRecognizer) {
        guard let card = gesture.view as? CardView,
              let profile = card.profile else { return }

        let detailVC = ProfileDetailViewController()
        detailVC.profile = profile
        detailVC.modalPresentationStyle = .fullScreen
        present(detailVC, animated: true, completion: nil)
    }
    

    @objc func handlePan(_ gesture: UIPanGestureRecognizer) {
        guard let card = gesture.view as? CardView else { return }
        let translation = gesture.translation(in: view)

        card.center = CGPoint(x: view.center.x + translation.x, y: view.center.y + translation.y)
        let rotationAngle = translation.x / (view.frame.width / 2) * 0.5
        card.transform = CGAffineTransform(rotationAngle: rotationAngle)
        
        // for background indication on swipe
        if translation.x > 10 {
            view.backgroundColor = UIColor.green.withAlphaComponent(0.3)
        } else {
            view.backgroundColor = UIColor.red.withAlphaComponent(0.3)
        }


        if gesture.state == .ended {
            view.backgroundColor = .white
            if abs(translation.x) > 100 {
                // Swipe left or right
                UIView.animate(withDuration: 0.3, animations: {
                    card.center = CGPoint(x: card.center.x + translation.x * 2, y: card.center.y + translation.y * 0.5)
                    card.alpha = 0
                }) { _ in
                    card.removeFromSuperview()
                    self.cardStack.removeFirst()
                    self.currentCardIndex += 1
                    if self.cardStack.isEmpty {
                        self.showEndCredit()
                    }
                }
            } else {
                // Return to center
                #warning("TODO: Animation back to initial card position with aligning to other cards")
                UIView.animate(withDuration: 0.3) {
                    card.center = self.view.center
                    card.transform = .identity
                }
            }
        }
    }
    
    private func showEndCredit() {
        let endCreditView = EndCreditView(frame: view.bounds)
        endCreditView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(endCreditView)
    }

    @objc private func reloadProfiles() {
        view.subviews.forEach { if $0 is EndCreditView { $0.removeFromSuperview() } }
        setupCards()
    }
}

