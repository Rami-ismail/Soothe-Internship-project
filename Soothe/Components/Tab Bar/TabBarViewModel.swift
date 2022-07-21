//
//  TabBarViewModel.swift
//  Soothe
//
//  Created by MyMac on 20/07/2022.
//

import Foundation
import UIKit
class TabBarViewModel{
    var viewModels: [ViewModels] = [.Home(.init()),.Home(.init()),.Home(.init())]
    var viewcontrollers : [ViewController] = []
    func viewModelToViewController(){
        var counter = 0
        viewModels.forEach { viewmodel in
            if counter != 2 {
                switch viewmodel{
                case .Home(let viewModel) :
                    viewcontrollers.append(ViewController(viewModel: viewModel))
                }
                
            }
            counter += 1
        }
        
    }
}
