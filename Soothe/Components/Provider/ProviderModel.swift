//
//  ProviderModel.swift
//  Soothe
//
//  Created by MyMac on 29/06/2022.
//

import Foundation
struct Provider {
    var firstName : String = ""
    var lastName : String = ""
    var fullname : String {
        return firstName + " " + lastName
    }
    var gender : gender = .unspecified
    var profileimage : String = "ProviderPlaceholder"
    var rating : Double = 0
    var ispending : Bool = true
}

enum gender {
    case male
    case female
    case unspecified
}
