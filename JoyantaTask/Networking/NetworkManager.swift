//
//  NetworkManager.swift
//  JoyantaTask
//
//  Created by Joyanta Mondal on 16/11/25.
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case requestFailed
    case decodingFailed
    case noData
}

final class NetworkManager {

    static let shared = NetworkManager()
    private init() {}

    func request<T: Decodable>(_ endpoint: Endpoint, decode: T.Type) async throws -> T {

        // Build URL
        guard let url = URL(string: endpoint.baseURL + endpoint.path) else {
            throw NetworkError.invalidURL
        }
                
        var request = URLRequest(url: url)

        // Assign HTTP method
        request.httpMethod = endpoint.method.rawValue

        // Make request
        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse, 200..<300 ~= httpResponse.statusCode else {
            throw NetworkError.requestFailed
        }
        
        // Empty Data
        guard !data.isEmpty else {
            throw NetworkError.noData
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingFailed
        }
    }
}
