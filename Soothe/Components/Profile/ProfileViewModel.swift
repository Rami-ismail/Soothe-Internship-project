//
//  ProfileViewModel.swift
//  Soothe
//
//  Created by MyMac on 21/07/2022.
//

import Foundation
class ProfileViewModel{
    var model : Profile
    init(model : Profile){
        self.model = model
    }
    var firstname:String {
        model.firstname
    }
    var lastname:String{
        model.lastname
    }
    var number:String {
        model.number
    }
    var profileimagename: String {
        model.profileimagename
    }
    var imageName = "person"
}
