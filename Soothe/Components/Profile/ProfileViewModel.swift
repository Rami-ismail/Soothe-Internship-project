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
        Task{
            let models:[Profile] = try await APIcaller.shared.getData(endpoint: .fetchUserInfo,type: [Profile].self)
            if (models.count != 0) {self.model = models[0]}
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
    func sendObject(){
        Task{
            let address = Adress(street: "beirut", suite: "suite", city: "beirut", zipcode: "0000")
            let model = Profile(id: Int.random(in: 1..<1000), name: "rami", username: "yuto", email: "ramiismail2018@gmail.com", address: address)
            let response : Profile = try await APIcaller.shared.sendData(endpoint: .postUserInfo, body: model)
            print(response)
        }
    }
}

