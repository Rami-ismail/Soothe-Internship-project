//
//  ApiCaller.swift
//  custom_cells_with_MVVM
//
//  Created by MyMac on 21/06/2022.
//

import Foundation
import Combine
class APIcaller {
    static let shared = APIcaller()
    
    private init(){}
    
    private var cancellables = Set<AnyCancellable>()
    
    func getData<T: Decodable>(endpoint: Endpoint, type: T.Type) -> Future<[T], Error> {
        return Future<[T], Error> {  promise in
            URLSession.shared.dataTaskPublisher(for: endpoint.urlstring)
                .map{$0.data}
                .decode(type: [T].self, decoder: JSONDecoder())
                .receive(on: RunLoop.main)
                .sink(receiveCompletion: { (completion) in
                    if case let .failure(error) = completion {
                        switch error {
                        case let decodingError as DecodingError:
                            promise(.failure(decodingError))
                        case let apiError as NetworkError:
                            promise(.failure(apiError))
                        default:
                            promise(.failure(NetworkError.unknown))
                        }
                    }
                }, receiveValue: {
                    promise(.success($0))
                    
                })
                .store(in: &self.cancellables)
        }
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
        case .fetchMassageInfo : return  URL(string: "Sample URL")!
        case .fetchAppointmentInfo : return URL(string: "Sample URL")!
        case .fetchProviderInfo : return URL(string: "Sample URL")!
        }
    }
}

extension NetworkError: LocalizedError {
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
}


