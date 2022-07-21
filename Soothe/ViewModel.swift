//
//  ViewModel.swift
//  Soothe
//
//  Created by MyMac on 07/07/2022.
//

import Foundation
import Combine
class ViewModel  : ObservableObject{
    private var cancellables = Set<AnyCancellable>()
    @Published var viewModels :[TableCellViewModel] = []
    var imageName = "house"
    private var completed : [Appointment] = [
        Appointment(state: .requested, massage: SwedishMassage(),
                                                providers: [
                                                    Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
                                                ], datetime: "Mon, Jul 15 @ 9:00 pm"),
        Appointment(state: .requested, massage: CouplesMassage(),
                                                providers: [
                                                    Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
                                                    Provider(),
                                                ], datetime: "Mon, Jul 15 @ 9:00 pm"),
        Appointment(state: .requested, massage: SwedishMassage(),
                                                providers: [
                                                    Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
                                                ], datetime: "Mon, Jul 15 @ 9:00 pm"),
        Appointment(state: .requested, massage: CouplesMassage(),
                                                providers: [
                                                    Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
                                                    Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
                                                ], datetime: "Mon, Jul 15 @ 9:00 pm"),
    ]
    private var upcoming: [Appointment] = [
        Appointment(state: .requested, massage: CouplesMassage(),
                                                providers: [
                                                    Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
                                                    Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
                                                ], datetime: "Mon, Jul 15 @ 9:00 pm"),
        Appointment(state: .confirmedbutprovidermissing, massage: CouplesMassage(),
                                                providers: [
                                                    Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
                                                    Provider(),
                                                ], datetime: "Mon, Jul 15 @ 9:00 pm"),
        Appointment(state: .requested, massage: SwedishMassage(),
                                                providers: [
                                                    Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
                                                ], datetime: "Mon, Jul 15 @ 9:00 pm"),
        Appointment(state: .requested, massage: CouplesMassage(),
                                                providers: [
                                                    Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
                                                    Provider(firstName: "John", lastName: "doe", gender: .male, profileimage: "JohnImage", rating: 4.98, ispending: false),
                                                ], datetime: "Mon, Jul 15 @ 9:00 pm"),
    ]
    var placeholderviewmodel: PlaceholderViewModel = PlaceholderViewModel(model: Placeholder())
    
    func generateViewmodelsFromModels(){
        if (!completed.isEmpty && !upcoming.isEmpty){
            var appointmentviewmodels:[AppointmentTableCellViewModel] = []
            var collectionviewmodel : [AppointmentViewModel] = []
            completed.forEach { Appointment in
                appointmentviewmodels.append(AppointmentTableCellViewModel(model: Appointment))
            }
            upcoming.forEach { Appointment in
                collectionviewmodel.append(AppointmentViewModel(model: Appointment))
            }
            viewModels.append(.collectionViewModel(viewmodels: collectionviewmodel))
            viewModels.append(.pastAppointementTableCellViewModel(viewmodels: appointmentviewmodels))
        }
        else if (completed.isEmpty && !upcoming.isEmpty){
            var appointmentviewmodels:[AppointmentViewModel] = []
            upcoming.forEach { Appointment in
                appointmentviewmodels.append(AppointmentViewModel(model: Appointment))
            }
            viewModels.append(.upcomingAppointmentTableCellViewModel(viewModels: appointmentviewmodels))
            
        }
        else if (!completed.isEmpty && upcoming.isEmpty){
            var appointmentviewmodels:[AppointmentTableCellViewModel] = []
            completed.forEach { Appointment in
                appointmentviewmodels.append(AppointmentTableCellViewModel(model: Appointment))
            }
            viewModels.append(.placeholder(viewmodel: placeholderviewmodel))
            viewModels.append(.pastAppointementTableCellViewModel(viewmodels: appointmentviewmodels))
            
        }
    }
}
    

