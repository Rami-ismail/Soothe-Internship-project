//
//  States.swift
//  Soothe
//
//  Created by MyMac on 30/06/2022.
//

import Foundation
enum AppointmentState {
    case requested
    case confirmed
    case confirmedbutprovidermissing
    case completed
    case unbooked
}
enum ProviderState {
    case pending
    case appointed
}
enum TableCellViewModel {
    case collectionViewModel(viewmodel:[AppointmentViewModel])
    case pastAppointementTableCellViewModel(viewmodels:[PastAppointmentTableCellViewModel])
    case upcomingAppointmentTableCellViewModel(viewModels:[AppointmentViewModel])
    case placeholder(viewmodel: PlaceholderViewModel)
}
enum TabBarViewModels {
    case Home (HomeViewModel)
    case Profile(ProfileViewModel)
    case CTA(CTAViewModel)
}
