//
//  ProviderViewModel.swift
//  Soothe
//
//  Created by MyMac on 29/06/2022.
//

import Foundation
import UIKit
class ProviderViewModel{

    var model : Provider
    init(model : Provider){
        self.model = model
    }
    var firstName : String {
        return model.firstName
    }
    var lastName : String{
        return model.lastName
    }
    var fullname : String {
        return model.fullname
    }
    var gender : gender {
        return model.gender
    }
    var ispending : Bool {
        return model.ispending
    }
    var profileimage : String{
        return ispending ? "ProviderPlaceholder": model.profileimage
    }
    var rating : Double {
        model.rating
    }
    
}
