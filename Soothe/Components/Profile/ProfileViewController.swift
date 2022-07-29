//
//  ProfileViewController.swift
//  Soothe
//
//  Created by MyMac on 21/07/2022.
//

import UIKit
import Alamofire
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
        lbl.text = viewModel.name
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
        lbl.text = viewModel.email
        return lbl
    }()
    private lazy var image : UIImageView = {
        var img = UIImageView()
        img.image = UIImage(named: viewModel.profileimagename)
        img.frame = CGRect(x:0,y:0,width: 200,height:200)
        img.layer.cornerRadius = img.frame.width/2
        img.layer.masksToBounds = false
        img.clipsToBounds = true
        return img
    }()
    private lazy var button : UIButton = {
        var btn = UIButton()
        btn.layer.cornerRadius = 20
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.backgroundColor = .systemRed
        btn.clipsToBounds = true
        btn.setTitle("Send", for: .normal)
        btn.titleLabel?.textAlignment = .center
        btn.titleLabel?.font = UIFont.systemFont(ofSize: 15)
        btn.addTarget(self, action: #selector(sendprofile), for: .touchUpInside)
        return btn
    }()
    @objc func sendprofile(){
        viewModel.sendObject()
    }
    func setupView(){
        view.addSubview(stackView)
        stackView.addArrangedSubview(image)
        stackView.addArrangedSubview(nameLabel)
        stackView.addArrangedSubview(numberLabel)
        stackView.addArrangedSubview(button)
        var stackViewconstraints = [NSLayoutConstraint]()
        stackViewconstraints.append(contentsOf: [
            stackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
        ])
        NSLayoutConstraint.activate(stackViewconstraints)
        var imageconstraints = [NSLayoutConstraint]()
        imageconstraints.append(contentsOf: [
            image.widthAnchor.constraint(equalToConstant: 200),
            image.heightAnchor.constraint(equalToConstant: 200)
        ])
        NSLayoutConstraint.activate(imageconstraints)
        var buttonconstraints = [NSLayoutConstraint]()
        buttonconstraints.append(contentsOf: [
            button.widthAnchor.constraint(equalToConstant: 100),
           
        ])
        NSLayoutConstraint.activate(buttonconstraints)
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupView()
        
}
}
