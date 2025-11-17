//
//  PortFolioViewModel.swift
//  JoyantaTask
//
//  Created by Joyanta Mondal on 15/11/25.
//

import Foundation
import Combine

@MainActor
class PortfolioViewModel: ObservableObject {
    @Published var portfolioResponseModel: PortfolioResponseModel?
    
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol = APIService()) {
            self.apiService = apiService
        }
    
    var currentSum: Double {
        var currentValue = 0.0
        if let userHolding = portfolioResponseModel?.data?.userHolding {
            for value in userHolding {
                currentValue += ((value.ltp) * Double(value.quantity))
            }
        }
        return currentValue
    }
    
    var totalInvestment: Double {
        var totalInvestment = 0.0
        if let userHolding = portfolioResponseModel?.data?.userHolding {
            for value in userHolding {
                totalInvestment += (value.avgPrice) * Double(value.quantity)
            }
        }
        return totalInvestment
    }
    
    var totalPNL: Double {
        currentSum - totalInvestment
    }
    
    var todaysPNL: Double {
        var todaysPNL = 0.0
        if let userHolding = portfolioResponseModel?.data?.userHolding {
            for value in userHolding {
                let perday = ((value.close - value.ltp) * Double(value.quantity))
                                
                todaysPNL += perday
            }
        }
        return Double(todaysPNL)
    }
    
    func calculatePNL(userDetails: UserHoldingDataModel)-> Double {
        ((userDetails.ltp) * Double(userDetails.quantity)) - ((userDetails.avgPrice) * Double(userDetails.quantity))
    }
    
    func fetchDataForLandingPage() async throws {
        do {
            portfolioResponseModel = try await apiService.getDataForLandingPage()
            CacheManager.shared.save(portfolioResponseModel ?? nil)
            print("Online data loaded")
        } catch {
            if let cached = CacheManager.shared.load() {
                portfolioResponseModel =  cached
                print("Offline data loaded")
            }
        }
    }
}
