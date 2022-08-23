//
//  AppointmentTableCellViewModel.swift
//  Soothe
//
//  Created by MyMac on 06/07/2022.
//

import Foundation
class PastAppointmentTableCellViewModel{
    var model : Appointment
    init(model : Appointment){
        self.model = model
    }
    var title:String {
        return model.massage.name
    }
    var providers : [ProviderViewModel]{
        var providers = [ProviderViewModel]()
        model.providers.forEach({(provider) in
            let viewmodel = ProviderViewModel(model: provider)
            providers.append(viewmodel)
        })
        return providers
    }
    var providertitle : String {
        var title = NSLocalizedString("With_Keyword", comment: "")
        if !providers.isEmpty {
            var counter = 1
            providers.forEach { providerViewModel in
                switch providerViewModel.gender {
                case .unspecified : ()
                default : if (counter > 1) {title.append(NSLocalizedString("And_Keyword", comment: "") + providerViewModel.firstName)}
                    else {title.append(providerViewModel.firstName)}
                    counter+=1
                }
                
            }
        }
        return title
    }
    var datetitle:String {
        return model.datetime
    }
}
