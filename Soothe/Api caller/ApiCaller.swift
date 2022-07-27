//
//  ApiCaller.swift
//  custom_cells_with_MVVM
//
//  Created by MyMac on 21/06/2022.
//

import Foundation
import Combine
import Alamofire
class APIcaller {
    static let shared = APIcaller()
    
    private init(){}
    
    var cancellables = Set<AnyCancellable>()
    
    func getData<T: Decodable>(endpoint: FetchEndpoint, type: T.Type = T.self) -> Future<T, AFError> {
        return Future<T, AFError> {  promise in
            AF.request(endpoint.urlstring,method: .get)
                .publishDecodable(type:T.self,decoder: JSONDecoder())
                .value()
                .receive(on: DispatchQueue.main)
                .sink(receiveCompletion: { (completion) in
                    print("request completed")
                }, receiveValue: {
                    promise(.success($0))
                })
                .store(in: &self.cancellables)
    }
}
 
enum FetchEndpoint{
    case fetchUserInfo
    case fetchAppointmentInfo
    case fetchProviderInfo
    var urlstring : URL {
        switch self {
        case .fetchUserInfo : return  URL(string: "https://soothe-cme-internship-default-rtdb.firebaseio.com/.json")!
        case .fetchAppointmentInfo : return URL(string: "https://jsonplaceholder.typicode.com/users")!
        case .fetchProviderInfo : return URL(string: "https://jsonplaceholder.typicode.com/users")!
        }
    }
}
    
    enum PostEndpoint{
        case postUserInfo
        case postAppointmentInfo
        case postProviderInfo
        var urlstring : URL {
            switch self {
            case .postUserInfo : return  URL(string: "https://soothe-cme-internship-default-rtdb.firebaseio.com/:user.json")!
            case .postAppointmentInfo : return URL(string: "https://jsonplaceholder.typicode.com/users")!
            case .postProviderInfo : return URL(string: "https://jsonplaceholder.typicode.com/users")!
            }
        }
    }
}
    

