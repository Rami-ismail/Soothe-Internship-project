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
        viewModel.viewModelToViewController()
        self.setViewControllers(viewModel.viewcontrollers, animated: true)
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
    
    func setupTabBar(){
        guard let items = self.tabBar.items else {return }
        var counter = 0
        for vc in viewModel.viewcontrollers {
            switch vc {
            case let vc as ViewController:
                items[counter].image = UIImage(systemName: vc.viewModel.imageName)
                counter+=1
            case let vc as ProfileViewController:
                items[counter].image = UIImage(systemName: vc.viewModel.imageName)
                counter+=1
            default : break
                
            }
        }
//        for x in 0..<items.count {
//                items[x].image = UIImage(systemName: viewModel.viewcontrollers[x].viewModel.imageName)
//            }
        }
 
   
    
    }


