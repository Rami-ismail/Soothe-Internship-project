//
//  PlaceholderViewCollectionCell.swift
//  Soothe
//
//  Created by MyMac on 12/07/2022.
//

import UIKit

class PlaceholderViewTableCell: UITableViewCell {
    var viewModel: PlaceholderViewModel! {
        didSet {
            configureView()
        }
    }
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupView()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    static let reuseIdentifier = "placeholder cell"
    private lazy var stackView : UIStackView = {
        var stkView = UIStackView()
        stkView.translatesAutoresizingMaskIntoConstraints = false
        stkView.alignment = .center
        stkView.axis = .vertical
        stkView.distribution = .fillProportionally
        stkView.layer.borderWidth = 1
        stkView.layer.cornerRadius = 8
        stkView.layer.masksToBounds = true
        stkView.spacing = 5
        stkView.isLayoutMarginsRelativeArrangement = true
        stkView.layoutMargins = UIEdgeInsets(top: 50, left:20 , bottom:50, right: 20)
        return stkView
    }()

    private lazy var headlineLabel : UILabel = {
        var headlbl = UILabel()
        headlbl.textAlignment = .center
        headlbl.numberOfLines = 1
        headlbl.contentMode = .scaleAspectFit
        headlbl.translatesAutoresizingMaskIntoConstraints = false
        headlbl.font = UIFont.boldSystemFont(ofSize: 20)
        return headlbl
    }()
    private lazy var underlineLabel : UILabel = {
        var underlbl = UILabel()
        underlbl.lineBreakMode = .byWordWrapping
        underlbl.numberOfLines = 0
        underlbl.contentMode = .scaleAspectFill
        underlbl.textAlignment = .center
        return underlbl
    }()
    private lazy var bookingButton : UIButton = {
        var config = UIButton.Configuration.borderless()
        config.baseForegroundColor = .white
        var btn = UIButton(configuration: config, primaryAction: nil)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.layer.cornerRadius = 20
        btn.backgroundColor = .systemRed
        btn.setTitle(NSLocalizedString("PlaceholderView_BUTTONTEXT", comment: ""), for: .normal)
        btn.titleLabel?.textAlignment = .center
        btn.titleLabel?.font = UIFont.systemFont(ofSize: 15)
        btn.addTarget(self, action: #selector(didTapButton), for: .touchUpInside)
        return btn
    }()
    @objc func didTapButton(){
        
    }

    private func setupView(){

        contentView.addSubview(stackView)
        stackView.addArrangedSubview(headlineLabel)
        stackView.addArrangedSubview(underlineLabel)
        stackView.addArrangedSubview(bookingButton)        
        
        var stkviewconstraints = [NSLayoutConstraint]()
        stkviewconstraints.append(contentsOf: [
           stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor,constant: -20),
           stackView.topAnchor.constraint(equalTo: contentView.topAnchor,constant: 20),
           stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor,constant:  -10),
           stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor,constant: 10)
        ])
       NSLayoutConstraint.activate(stkviewconstraints)
        
        var buttonconstraints = [NSLayoutConstraint]()
        buttonconstraints.append(contentsOf: [
            bookingButton.heightAnchor.constraint(equalToConstant: 40)
        ])
       NSLayoutConstraint.activate(buttonconstraints)
        
    }
        private func configureView(){
            headlineLabel.text = viewModel.headline
            underlineLabel.text = viewModel.underline
        }
}
