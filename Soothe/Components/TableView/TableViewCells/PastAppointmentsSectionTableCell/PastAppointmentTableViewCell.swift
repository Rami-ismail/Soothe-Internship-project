//
//  AppointmentTableViewCell.swift
//  Soothe
//
//  Created by MyMac on 06/07/2022.
//

import UIKit

class PastAppointmentTableViewCell: UITableViewCell {
    var viewModel: PastAppointmentTableCellViewModel! {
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
    static var reuseIdentifier : String = "TableCell"
    
    private lazy var horizontalStackView : UIStackView = {
        var stk = UIStackView()
        stk.axis = .horizontal
        stk.translatesAutoresizingMaskIntoConstraints = false
        stk.distribution = .equalSpacing
        return stk
    }()
    private lazy var verticalStackView : UIStackView = {
        var stk = UIStackView()
        stk.axis = .vertical
        stk.distribution = .fillProportionally
        stk.translatesAutoresizingMaskIntoConstraints = false
        return stk
    }()
    private lazy var buttonparentview : UIView = {
        var view = UIView()
        return view
    }()
    private lazy var providerView :ProviderView = {
        var providerView = ProviderView()
        providerView.semanticContentAttribute = .forceRightToLeft
        providerView.axis = .horizontal
        providerView.spacing = -20
        providerView.distribution = .fillEqually
        providerView.isLayoutMarginsRelativeArrangement = true
        providerView.layoutMargins = UIEdgeInsets(top: 30, left: 0, bottom:30, right: 10)
        providerView.translatesAutoresizingMaskIntoConstraints = false
        return providerView
    }()
    
    private lazy var titlelabel:UILabel = {
        var lbl = UILabel()
        lbl.textAlignment = .left
        lbl.numberOfLines = 0
        lbl.lineBreakMode = .byWordWrapping
        lbl.contentMode = .scaleAspectFit
        lbl.font = UIFont.boldSystemFont(ofSize: 16)
        return lbl
    }()
    private lazy var providerLabel: UILabel = {
        var lbl = UILabel()
        lbl.numberOfLines = 0
        lbl.textAlignment = .left
        return lbl
    }()
    private lazy var dateLabel: UILabel = {
        var lbl = UILabel()
        lbl.numberOfLines = 0
        lbl.textAlignment = .left
        return lbl
    }()
    private lazy var button : UIButton = {
        var config = UIButton.Configuration.plain()
        config.baseForegroundColor = .white
        config.cornerStyle = .capsule
        config.title = NSLocalizedString("AppointmentTableViewCell_Button_Text", comment: "")
        config.attributedTitle?.font = UIFont.systemFont(ofSize: 16)
        var btn = UIButton(configuration: config, primaryAction: nil)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.layer.cornerRadius = 15
        btn.backgroundColor = .red
        btn.titleLabel?.textAlignment = .center
        return btn
    }()
    
    private func configureView(){
        titlelabel.text = viewModel.title
        dateLabel.text = viewModel.datetitle
        providerLabel.text = viewModel.providertitle
        providerView.viewModel = viewModel.providers
    }
    private func setupView(){
        contentView.addSubview(horizontalStackView)
        horizontalStackView.addArrangedSubview(providerView)
        horizontalStackView.addArrangedSubview(verticalStackView)
        horizontalStackView.addArrangedSubview(buttonparentview)
        buttonparentview.addSubview(button)
        verticalStackView.addArrangedSubview(titlelabel)
        verticalStackView.addArrangedSubview(providerLabel)
        verticalStackView.addArrangedSubview(dateLabel)
        
        var horizontalStackViewconstraints = [NSLayoutConstraint]()
        horizontalStackViewconstraints.append(contentsOf: [
            horizontalStackView.topAnchor.constraint(equalTo: contentView.topAnchor),
            horizontalStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            horizontalStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            horizontalStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
        ])
        NSLayoutConstraint.activate(horizontalStackViewconstraints)
        
        var verticalStackViewconstraints = [NSLayoutConstraint]()
        verticalStackViewconstraints.append(contentsOf: [
            verticalStackView.widthAnchor.constraint(equalTo: horizontalStackView.widthAnchor,multiplier: 0.6),
            verticalStackView.topAnchor.constraint(equalTo: horizontalStackView.topAnchor),
        ])
        NSLayoutConstraint.activate(verticalStackViewconstraints)
        
        var buttonparentconstraints = [NSLayoutConstraint]()
        buttonparentconstraints.append(contentsOf: [
            buttonparentview.widthAnchor.constraint(equalTo: horizontalStackView.widthAnchor,multiplier: 0.2),
        ])
        NSLayoutConstraint.activate(buttonparentconstraints)
        
        var buttonconstraints = [NSLayoutConstraint]()
        buttonconstraints.append(contentsOf: [
            button.topAnchor.constraint(equalTo: buttonparentview.topAnchor,constant: 35),
            button.trailingAnchor.constraint(equalTo: buttonparentview.trailingAnchor,constant: -10),
            button.bottomAnchor.constraint(equalTo: buttonparentview.bottomAnchor,constant: -35),
        ])
        NSLayoutConstraint.activate(buttonconstraints)
    }
}
