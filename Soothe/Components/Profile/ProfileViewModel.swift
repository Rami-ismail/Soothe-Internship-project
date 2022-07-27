//
//  ProfileViewModel.swift
//  Soothe
//
//  Created by MyMac on 21/07/2022.
//

import Foundation
import Combine
class ProfileViewModel{
    var model : Profile
    var observer:AnyCancellable?
    init(model : Profile){
        self.model = model
        observer = APIcaller.shared.getData(endpoint: .fetchUserInfo,type: Profile.self)
            .sink { error in
                print(error)
            } receiveValue: { [weak self] value in
                print(value)
                self?.model = value
            }
    }
    var name:String {
        model.name
    }
    var username:String{
        model.username
    }
    var email:String {
        model.email
    }
    var profileimagename: String = "JohnImage"
    
    var imageName = "person"
}
