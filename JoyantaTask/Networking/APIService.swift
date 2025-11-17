//
//  APIService.swift
//  JoyantaTask
//
//  Created by Joyanta Mondal on 16/11/25.
//

import Foundation

protocol APIServiceProtocol {
    func getDataForLandingPage() async throws -> PortfolioResponseModel
}

struct APIService: APIServiceProtocol {
    func getDataForLandingPage() async throws -> PortfolioResponseModel {
        do {
            return try await NetworkManager.shared.request(APIEndpoints.landingPage, decode: PortfolioResponseModel.self)
        } catch {
            throw error
        }
    }
}
