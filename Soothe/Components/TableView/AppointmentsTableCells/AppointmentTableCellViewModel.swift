//
//  AppointmentTableCellViewModel.swift
//  Soothe
//
//  Created by MyMac on 06/07/2022.
//

import Foundation
class AppointmentTableCellViewModel{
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
        var title = "with "
        if !providers.isEmpty {
            var counter = 1
            providers.forEach { providerViewModel in
                counter+=1
                title.append(contentsOf: providerViewModel.firstName)
                if (counter == providers.count) {title.append(" and ")} else {title.append(" ")}
            }
        }
        return title
    }
    var datetitle:String {
        return model.datetime
    }
}
