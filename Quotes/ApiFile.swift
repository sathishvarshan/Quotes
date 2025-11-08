//
//  ApiFile.swift
//  Quotes
//
//  Created by hepto tech on 08/11/25.
//

import Foundation

class ApiClass{
    
    static let shared = ApiClass()
    
    func fetchData<T: Decodable>(model: T.Type) async throws -> T {
        guard let url = URL(string: baseURL) else {
                throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let decode = try JSONDecoder().decode(T.self, from: data)
        return decode
    }
    
}
