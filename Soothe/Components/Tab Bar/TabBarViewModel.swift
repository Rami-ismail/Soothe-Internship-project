//
//  TabBarViewModel.swift
//  Soothe
//
//  Created by MyMac on 20/07/2022.
//

import Foundation
import UIKit
class TabBarViewModel{
    var viewModels: [ViewModels] = [.Home(.init()),.Profile(.init(model: Profile()))]
    var viewcontrollers : [UIViewController] = []
    func viewModelToViewController(){
        var counter = 0
        viewModels.forEach { viewmodel in
            if counter != 2 {
                switch viewmodel{
                case .Home(let viewModel) :
                    viewcontrollers.append(ViewController(viewModel: viewModel))
                case .Profile(let viewModel):
                    viewcontrollers.append(ProfileViewController(viewModel: viewModel))
                }
                counter += 1
            }
            
        }
    }
}
