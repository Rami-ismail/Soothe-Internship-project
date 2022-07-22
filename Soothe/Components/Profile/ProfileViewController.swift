//
//  ProfileViewController.swift
//  Soothe
//
//  Created by MyMac on 21/07/2022.
//

import UIKit

class ProfileViewController: UIViewController {
    @Published var viewModel: ProfileViewModel
    init(viewModel:ProfileViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        self.title = NSLocalizedString("TabBar_ProfileTab_Name", comment: "")
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    private lazy var stackView : UIStackView = {
        var stkview = UIStackView()
        stkview.axis = .vertical
        stkview.alignment = .center
        stkview.translatesAutoresizingMaskIntoConstraints = false
        return stkview
    }()
    private lazy var nameLabel : UILabel = {
        var lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.textAlignment = .left
        lbl.numberOfLines = 0
        lbl.lineBreakMode = .byWordWrapping
        lbl.contentMode = .scaleAspectFill
        lbl.text = viewModel.firstname + " " + viewModel.lastname
        lbl.font = UIFont.boldSystemFont(ofSize: 18)
        return lbl
    }()
    private lazy var numberLabel : UILabel = {
        var lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.textAlignment = .left
        lbl.numberOfLines = 1
        lbl.lineBreakMode = .byWordWrapping
        lbl.contentMode = .scaleAspectFill
        lbl.font = UIFont.boldSystemFont(ofSize: 18)
        lbl.text = viewModel.number
        return lbl
    }()
    private lazy var image : UIImageView = {
        var img = UIImageView()
        img.image = UIImage(named: viewModel.profileimagename)
        img.frame = CGRect(x:0,y:0,width: 300,height:300)
        img.layer.cornerRadius = img.frame.width/2
        img.layer.masksToBounds = false
        img.clipsToBounds = true
        return img
    }()
    func setupView() {
        super.viewDidLayoutSubviews()
        view.addSubview(stackView)
        stackView.addArrangedSubview(image)
        stackView.addArrangedSubview(nameLabel)
        stackView.addArrangedSubview(numberLabel)
        var stackViewconstraints = [NSLayoutConstraint]()
        stackViewconstraints.append(contentsOf: [
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor,constant: 200),
            stackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            stackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor,constant: -200),
            stackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
        ])
        NSLayoutConstraint.activate(stackViewconstraints)
        var imageconstraints = [NSLayoutConstraint]()
        imageconstraints.append(contentsOf: [
            image.widthAnchor.constraint(equalToConstant: 300),
            image.heightAnchor.constraint(equalToConstant: 300)
        ])
        NSLayoutConstraint.activate(imageconstraints)
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupView()
    }    
}
