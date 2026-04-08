//
//  ScoreCounterView.swift
//  ExoCombine
//
//  Created by Rob on 08/04/2026.
//

import UIKit

protocol ScoreCounterView: AnyObject {
    func displayScore(_ score: Int)
    func displayMessage(_ message: String)
}

final class ScoreCounterViewController: UIViewController {
    
    var presenter: ScoreCounterPresenter?
    
    private let messageLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 16, weight: .regular)
        return label
    }()
    
    private let scoreLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.text = "Score : 0"
        return label
    }()
    
    private let incrementButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+1", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 22, weight: .bold)
        return button
    }()
    
    private let resetButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Reset", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .medium)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Score Counter"
        
        setupUI()
        setupActions()
    }
    
    private func setupUI() {
        let stackView = UIStackView(arrangedSubviews: [
            messageLabel,
            scoreLabel,
            incrementButton,
            resetButton
        ])
        
        stackView.axis = .vertical
        stackView.spacing = 24
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    private func setupActions() {
        incrementButton.addTarget(self, action: #selector(didTapIncrementButton), for: .touchUpInside)
        resetButton.addTarget(self, action: #selector(didTapResetButton), for: .touchUpInside)
    }
    
    @objc private func didTapIncrementButton() {
        
    }
    
    @objc private func didTapResetButton() {
        
    }
}
