//
//  PlaceHolderView.swift
//  Soothe
//
//  Created by MyMac on 28/06/2022.
//

import UIKit
import Combine
class PlaceHolderView: UIView {
    var viewModel: PlaceholderViewModel! {
        didSet {
            configureView()
        }
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private var ishiddenobserver: AnyCancellable?
    private lazy var stackView : UIStackView = {
        var stkView = UIStackView()
        stkView.translatesAutoresizingMaskIntoConstraints = false
        stkView.alignment = .center
        stkView.axis = .vertical
        stkView.frame = self.bounds
        stkView.spacing = 10
        return stkView
    }()
    private lazy var placeHolderImageView : UIImageView = {
        var imgView = UIImageView()
        imgView.translatesAutoresizingMaskIntoConstraints = false
        imgView.contentMode = .scaleToFill
        return imgView
    }()
    
    private lazy var headlineLabel : UILabel = {
        var headlbl = UILabel()
        headlbl.translatesAutoresizingMaskIntoConstraints = false
        headlbl.textAlignment = .center
        headlbl.font = UIFont.boldSystemFont(ofSize: 20)
        return headlbl
    }()
    
    private lazy var underlineLabel : UILabel = {
        var underlbl = UILabel()
        underlbl.numberOfLines = 0
        underlbl.lineBreakMode = .byWordWrapping
        underlbl.contentMode = .scaleToFill
        underlbl.textAlignment = .center
        underlbl.translatesAutoresizingMaskIntoConstraints = false
        underlbl.preferredMaxLayoutWidth = 300
        return underlbl
    }()
    
    private lazy var bookingButton : UIButton = {
        var btn = UIButton()
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.layer.cornerRadius = 20
        btn.backgroundColor = .systemRed
        btn.clipsToBounds = true
        btn.setTitle(NSLocalizedString("PlaceholderView_BUTTONTEXT", comment: ""), for: .normal)
        btn.titleLabel?.textAlignment = .center
        btn.titleLabel?.font = UIFont.systemFont(ofSize: 15)
        btn.addTarget(self, action: #selector(didTapButton), for: .touchUpInside)
        return btn
    }()
    @objc private func didTapButton() {
        viewModel.buttonTap()
    }
    private func setupView(){
        self.addSubview(stackView)
        stackView.addArrangedSubview(placeHolderImageView)
        stackView.addArrangedSubview(headlineLabel)
        stackView.addArrangedSubview(underlineLabel)
        stackView.addArrangedSubview(bookingButton)
        
        var stkviewconstraints = [NSLayoutConstraint]()
        stkviewconstraints.append(contentsOf: [
            stackView.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: self.centerYAnchor),
        ])
        NSLayoutConstraint.activate(stkviewconstraints)
        
        var imgviewconstraints = [NSLayoutConstraint]()
        imgviewconstraints.append(contentsOf: [
            placeHolderImageView.widthAnchor.constraint(equalToConstant: 100),
            placeHolderImageView.heightAnchor.constraint(equalToConstant:100),
        ])
        NSLayoutConstraint.activate(imgviewconstraints)
        
        var btnviewconstraints = [NSLayoutConstraint]()
        btnviewconstraints.append(contentsOf: [
            bookingButton.widthAnchor.constraint(equalToConstant: 100),
            bookingButton.heightAnchor.constraint(equalToConstant:40),
        ])
        NSLayoutConstraint.activate(btnviewconstraints)
    }
    private func configureView(){
        ishiddenobserver = viewModel.$ishidden.sink(receiveValue: {[weak self] value in self?.isHidden = value})
        headlineLabel.text = viewModel.headline
        underlineLabel.text = viewModel.underline
        placeHolderImageView.image = UIImage(named: viewModel.image)
    }
}
