//
//  CacheManager.swift
//  JoyantaTask
//
//  Created by Joyanta Mondal on 16/11/25.
//

import Foundation

final class CacheManager {
    static let shared = CacheManager()
    private init() {}

    private var cacheURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("portfolio_cache.json")
    }

    func save(_ model: PortfolioResponseModel?) {
        do {
            let encoded = try JSONEncoder().encode(model)
            try encoded.write(to: cacheURL)
        } catch {
            print("Cache save error:", error.localizedDescription)
        }
    }

    func load() -> PortfolioResponseModel? {
        do {
            let data = try Data(contentsOf: cacheURL)
            return try JSONDecoder().decode(PortfolioResponseModel.self, from: data)
        } catch {
            print("Cache load error:", error.localizedDescription)
            return nil
        }
    }
}
