//
//  ProfileModel.swift
//  Soothe
//
//  Created by MyMac on 21/07/2022.
//

import Foundation
struct Profile:Codable,Identifiable {
        var id : Int?
        var name : String=""
        var username:String=""
        var email:String=""
        var address:Adress?
}
struct Adress : Codable{
    var street:String
    var suite:String
    var city : String
    var zipcode:String
}
