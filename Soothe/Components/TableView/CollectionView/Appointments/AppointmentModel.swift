//
//  AppoitmentModel.swift
//  Soothe
//
//  Created by MyMac on 29/06/2022.
//

import Foundation

struct Appointment {
    var state : AppointmentState = .confirmedbutprovidermissing
    var massage : Massage = CouplesMassage()
    var providers : [Provider] = [
        Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
        Provider()
    ]
    var datetime : String = "Mon, Jul 15 @ 9:00 pm" //i'll format it as a date later
}

