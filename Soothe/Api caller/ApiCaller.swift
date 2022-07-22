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
    
    func getData<T: Decodable>(endpoint: Endpoint, type: T.Type = T.self) -> Future<[T], AFError> {
        return Future<[T], AFError> {  promise in
          //  URLSession.shared.dataTaskPublisher(for: endpoint.urlstring)
            AF.request(endpoint.urlstring)
                .publishDecodable(type:[T].self,decoder: JSONDecoder())
                .value()
                .receive(on: DispatchQueue.main)
                .sink(receiveCompletion: { (completion) in
                    print("eyy")
                }, receiveValue: {
                    promise(.success($0))
                    print("sucess")
                    
                })
                .store(in: &self.cancellables)
    }
}

enum NetworkError: Error {
    case invalidURL
    case responseError
    case unknown
}
enum Endpoint{
    case fetchMassageInfo
    case fetchAppointmentInfo
    case fetchProviderInfo
    var urlstring : URL {
        switch self {
        case .fetchMassageInfo : return  URL(string: "https://jsonplaceholder.typicode.com/users")!
        case .fetchAppointmentInfo : return URL(string: "https://jsonplaceholder.typicode.com/users")!
        case .fetchProviderInfo : return URL(string: "https://jsonplaceholder.typicode.com/users")!
        }
    }
}
/*extension NetworkError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return NSLocalizedString("API_CALLER_ERROR_InvalidURL", comment: "Invalid URL")
        case .responseError:
            return NSLocalizedString("API_CALLER_ERROR_Unexpectedstatuscode", comment: "Invalid response")
        case .unknown:
            return NSLocalizedString("API_CALLER_ERROR_Unknownerror", comment: "Unknown error")
        }
    }
}*/
}
