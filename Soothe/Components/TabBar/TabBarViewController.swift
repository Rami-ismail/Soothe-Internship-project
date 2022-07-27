//
//  TabBarViewController.swift
//  Soothe
//
//  Created by MyMac on 20/07/2022.
//

import UIKit

class TabBarViewController: UITabBarController {
    @Published var viewModel: TabBarViewModel
    init(viewModel:TabBarViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
    }
    private lazy var button: UIButton = {
        var btn = UIButton()
        btn.backgroundColor = .systemRed
        btn.setImage(UIImage(systemName: "plus"), for: .normal)
        btn.imageView?.tintColor = .white
        btn.frame = CGRect(x:0,y:0,width: 64,height: 64)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.layer.cornerRadius = btn.frame.width / 2
        return btn
    }()
    private func setupViews(){
        setupTabBar()
    }
    
    func setupTabBar(){
        let viewmodels = viewModel.viewModels
        var viewcontrollers : [UIViewController] = []
        for index in 0..<viewmodels.count {
            let vm = viewmodels[index]
            switch vm{
            case .Home(let homeviewmodel):
                viewcontrollers.append(HomeViewController(viewModel: homeviewmodel))
            case .Profile(let profileviewmodel):
                viewcontrollers.append(ProfileViewController(viewModel: profileviewmodel))
            case .CTA(_):
                viewcontrollers.append(UIViewController())
                tabBar.addSubview(button)
                var buttonconstraints = [NSLayoutConstraint]()
                buttonconstraints.append(contentsOf: [
                    button.widthAnchor.constraint(equalToConstant: 64),
                    button.heightAnchor.constraint(equalToConstant: 64),
                    button.centerXAnchor.constraint(equalTo: tabBar.centerXAnchor),
                    button.centerYAnchor.constraint(equalTo: tabBar.centerYAnchor,constant: -20)
                ])
                NSLayoutConstraint.activate(buttonconstraints)
            }
        }
        self.setViewControllers(viewcontrollers, animated: false)
        for index in 0..<viewmodels.count {
            let vm = viewmodels[index]
            guard let items = tabBar.items else {return}
            switch vm{
            case .Home(_):
               items[index].image = UIImage(systemName: "house")
            case .Profile(_):
               items[index].image = UIImage(systemName: "person")
            case .CTA(_):
                items[index].isEnabled = false
        }
}
}
}
