//
//  AppointmentViewModel.swift
//  Soothe
//
//  Created by MyMac on 29/06/2022.
//

import Foundation
class AppointmentViewModel{
    var model : Appointment
    init(model : Appointment){
        self.model = model
    }
    var state : AppointmentState{
        return model.state
    }
    var massage : Massage{
        return model.massage
    }
    var providers : [ProviderViewModel]{
        var providers = [ProviderViewModel]()
        model.providers.forEach({(provider) in
        let viewmodel = ProviderViewModel(model: provider)
            providers.append(viewmodel)
        })
        return providers
    }
    var datetime : String{
        return model.datetime
    }
    var rating : String {
        var counter = 1
        var text = ""
        providers.forEach { provider in
            if (counter != 1) { text.append(" / ")}
            !provider.ispending ? text.append( "★\(provider.rating)") : ()
            counter += 1
            }
        return text
    }
    var title : String {
        var title = massage.name + NSLocalizedString("With_Keyword", comment: "")
        if (!providers.isEmpty) {
            var counter = 1
            providers.forEach {provider in
                counter+=1
                provider.ispending ? title.append("\(provider.gender) Provider") : title.append(provider.firstName)
                if (counter == providers.count) {title.append(NSLocalizedString("And_Keyword", comment: ""))} else {title.append(" ")}
                
            }
        }
        return title
    }
} 

