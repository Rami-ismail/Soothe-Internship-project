//
//  AppointmentView.swift
//  Soothe
//
//  Created by MyMac on 01/07/2022.
//

import UIKit

class AppointmentView: UIView {
    var viewModel: AppointmentViewModel! {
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

     private lazy var imageView : UIImageView = {
        var imgView = UIImageView()
        imgView.translatesAutoresizingMaskIntoConstraints = false
        return imgView
    }()
    private lazy var appointementStateLabel : UILabel = {
        var lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.textAlignment = .left
        lbl.backgroundColor = .white
        lbl.textColor = .black
        lbl.layer.masksToBounds = true
        lbl.layer.cornerRadius = 2
        lbl.contentMode = .scaleAspectFit
        lbl.font = UIFont.systemFont(ofSize: 10)
        return lbl
    }()
    private lazy var providerStateLabel : UILabel = {
        var lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.textAlignment = .left
        lbl.textColor = .gray
        lbl.font = UIFont.systemFont(ofSize: 10)
        return lbl
    }()
    private lazy var titleLabel : UILabel = {
        var lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.textAlignment = .left
        lbl.numberOfLines = 0
        lbl.lineBreakMode = .byWordWrapping
        lbl.contentMode = .scaleAspectFill
        lbl.font = UIFont.boldSystemFont(ofSize: 18)
        return lbl
    }()
    private lazy var dateLabel : UILabel = {
        var lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.textAlignment = .left
        lbl.font = UIFont.systemFont(ofSize: 15)
        return lbl
    }()
    private lazy var detailStackView : UIStackView = {
        var stkView = UIStackView()
        stkView.translatesAutoresizingMaskIntoConstraints = false
        stkView.alignment = .leading
        stkView.axis = .vertical
        stkView.distribution = .fillProportionally
        stkView.isLayoutMarginsRelativeArrangement = true
        stkView.layoutMargins = UIEdgeInsets(top: 5, left: 10, bottom: 0, right: 0)
        return stkView
    }()
    private lazy var mainStackView : UIStackView = {
        var stkView = UIStackView()
        stkView.translatesAutoresizingMaskIntoConstraints = false
        stkView.alignment = .center
        stkView.axis = .vertical
        stkView.distribution = .fillEqually
        return stkView
    }()
    private lazy var summaryStackView : UIStackView = {
        var stkView = UIStackView()
        stkView.translatesAutoresizingMaskIntoConstraints = false
        stkView.alignment = .center
        stkView.distribution = .fill
        stkView.axis = .horizontal
        return stkView
    }()

    private lazy var providerView :ProviderView = {
        var providerView = ProviderView()
        providerView.alignment = .leading
        providerView.semanticContentAttribute = .forceRightToLeft
        providerView.axis = .horizontal
        providerView.spacing = -15
        providerView.distribution = .fillEqually
        providerView.isLayoutMarginsRelativeArrangement = true
        providerView.layoutMargins = UIEdgeInsets(top: -40, left: 0, bottom:40, right: 10)
        providerView.translatesAutoresizingMaskIntoConstraints = false
        return providerView
    }()
    private func setupView(){
        self.layer.cornerRadius = 15
        self.layer.borderWidth = 1
        self.layer.borderColor = UIColor.lightGray.cgColor
        self.layer.masksToBounds = true
        self.addSubview(mainStackView)
        mainStackView.addArrangedSubview(imageView)
        mainStackView.addArrangedSubview(summaryStackView)
        summaryStackView.addArrangedSubview(detailStackView)
        summaryStackView.addArrangedSubview(providerView)
        detailStackView.addArrangedSubview(providerStateLabel)
        detailStackView.addArrangedSubview(titleLabel)
        detailStackView.addArrangedSubview(dateLabel)
        imageView.addSubview(appointementStateLabel)
    
        var appointementStateLabelconstraints = [NSLayoutConstraint]()
        appointementStateLabelconstraints.append(contentsOf: [
            appointementStateLabel.heightAnchor.constraint(equalTo : imageView.heightAnchor , multiplier: 0.1),
            appointementStateLabel.leadingAnchor.constraint(equalTo : imageView.leadingAnchor , constant: 10),
            appointementStateLabel.topAnchor.constraint(equalTo : imageView.topAnchor,constant: 10),
        ])
        NSLayoutConstraint.activate(appointementStateLabelconstraints)
    
        
        var providerViewconstraints = [NSLayoutConstraint]()
        providerViewconstraints.append(contentsOf: [
            providerView.heightAnchor.constraint(equalTo: detailStackView.heightAnchor,multiplier: 0.3),
        ])
        NSLayoutConstraint.activate(providerViewconstraints)
        var summaryStackViewconstraints = [NSLayoutConstraint]()
        summaryStackViewconstraints.append(contentsOf: [
            summaryStackView.widthAnchor.constraint(equalTo: mainStackView.widthAnchor),
        ])
        NSLayoutConstraint.activate(summaryStackViewconstraints)

        
        var mainStackViewconstraints = [NSLayoutConstraint]()
        mainStackViewconstraints.append(contentsOf: [
            mainStackView.widthAnchor.constraint(equalTo: self.widthAnchor),
            mainStackView.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            mainStackView.topAnchor.constraint(equalTo: self.topAnchor),
            mainStackView.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -10)
        ])
        NSLayoutConstraint.activate(mainStackViewconstraints)
        var imgViewconstraints = [NSLayoutConstraint]()
        imgViewconstraints.append(contentsOf: [
            imageView.widthAnchor.constraint(equalTo: mainStackView.widthAnchor),
        ])
        NSLayoutConstraint.activate(imgViewconstraints)
        
    }

    private func configureAppointementState(){
        switch viewModel.state {
        case .unbooked : appointementStateLabel.text = NSLocalizedString("AppointmentView_UNBOOKED_STATE", comment: "")
        case .completed : self.removeFromSuperview()
        case .confirmed : appointementStateLabel.text = NSLocalizedString("AppointmentView_CONFIRMED_STATE", comment: "")
        case .confirmedbutprovidermissing :
            appointementStateLabel.text = NSLocalizedString("AppointmentView_CONFIRMEDBUTPROVIDERMISSING_STATE", comment: "")
            appointementStateLabel.textColor = .systemOrange
        case .requested : appointementStateLabel.text = NSLocalizedString("AppointmentView_REQUESTED_STATE", comment: "")
        }
    }
    
    private func configureView(){
        configureAppointementState()
        providerStateLabel.text = viewModel.rating
        providerView.viewModel = viewModel.providers
        titleLabel.text = viewModel.title
        dateLabel.text = viewModel.datetime
        imageView.image = UIImage(named :viewModel.massage.image)
    }
}
