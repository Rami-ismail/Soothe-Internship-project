//
//  ProfileModel.swift
//  Soothe
//
//  Created by MyMac on 21/07/2022.
//

import Foundation
struct Profile:Codable {
        var name : String=""
        var username:String=""
        var email:String=""
        var address:Adress?
        //var profileimagename: String = "JohnImage"
}
struct Adress : Codable{
    var street:String
    var suite:String
    var city : String
    var zipcode:String
}
