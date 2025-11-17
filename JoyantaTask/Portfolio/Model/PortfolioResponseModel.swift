//
//  PortfolioResponseModel.swift
//  JoyantaTask
//
//  Created by Joyanta Mondal on 15/11/25.
//

import Foundation

struct PortfolioResponseModel: Codable {
    let data: DataModel?
}

struct DataModel: Codable {
    let userHolding: [UserHoldingDataModel]?
}

// MARK: - User Holding
struct UserHoldingDataModel: Codable, Hashable {
    let symbol: String
    let quantity: Int
    let ltp, avgPrice, close: Double
}
