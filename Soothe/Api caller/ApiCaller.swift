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
    
    func getData<T: Decodable>(endpoint: FetchEndpoint, type: [T].Type = [T].self) async throws -> [T]{
        let (data,_) = try await URLSession.shared.data(from: endpoint.urlstring)
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        let users = try decoder.decode(type, from: data)
        return users
    }
    func sendData<T:Decodable,E:Encodable>(endpoint: PostEndpoint, body:E ) async throws -> T {
        do {
            let request = try URLRequest(url: endpoint.urlstring, method: .post)
            let encoder = JSONEncoder()
            encoder.keyEncodingStrategy = .convertToSnakeCase
            let data = try encoder.encode(body)
            let response = try await URLSession.shared.upload(for:request,from:data)
            return try JSONDecoder().decode(T.self, from: response.0)
        }
    }
 
enum FetchEndpoint{
    case fetchUserInfo
    case fetchAppointmentInfo
    case fetchProviderInfo
    var urlstring : URL {
        switch self {
        case .fetchUserInfo : return  URL(string: "https://soothe-cme-internship-default-rtdb.firebaseio.com/.json")!
        case .fetchAppointmentInfo : return URL(string: "mongodb+srv://rami_ismail:Ramichko1234@cluster0.gaicjuo.mongodb.net/test")!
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
            case .postUserInfo : return  URL(string: "https://soothe-cme-internship-default-rtdb.firebaseio.com/.json")!
            case .postAppointmentInfo : return URL(string: "https://jsonplaceholder.typicode.com/users")!
            case .postProviderInfo : return URL(string: "https://jsonplaceholder.typicode.com/users")!
            }
        }
    }
}
    

