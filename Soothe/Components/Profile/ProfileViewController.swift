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
        stkview.distribution = .fillProportionally
        stkview.frame = view.bounds
        return stkview
    }()
    private lazy var nameLabel : UILabel = {
     var lbl = UILabel()
     lbl.text = "test"
     lbl.numberOfLines = 0
     return lbl
    }()
    private lazy var numberLabel : UILabel = {
     var lbl = UILabel()
    lbl.text = "test"
    lbl.numberOfLines = 0
     return lbl
    }()
    private lazy var image : UIImageView = {
     var img = UIImageView()
     img.image = UIImage(named: viewModel.profileimagename)
     return img
    }()
    func setupView() {
         super.viewDidLayoutSubviews()
         view.addSubview(stackView)
        stackView.addSubview(nameLabel)
        stackView.addSubview(numberLabel)
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
       
    }

}
