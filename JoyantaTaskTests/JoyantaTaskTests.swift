//
//  JoyantaTaskTests.swift
//  JoyantaTaskTests
//
//  Created by Joyanta Mondal on 15/11/25.
//

import XCTest
@testable import JoyantaTask

@MainActor
final class JoyantaTaskTests: XCTestCase {

    var viewModel: PortfolioViewModel!
    let portfolioResponseModelMock = PortfolioResponseModel(
        data: DataModel(userHolding: [
                UserHoldingDataModel(symbol: "SBI", quantity: 100, ltp: 150.0, avgPrice: 100.0, close: 120),
                UserHoldingDataModel(symbol: "AXIS", quantity: 10, ltp: 150.0, avgPrice: 100.0, close: 120)
        ]))
    
    override func setUp() {
        super.setUp()
        viewModel = PortfolioViewModel()
        viewModel.portfolioResponseModel = portfolioResponseModelMock
    }
    
    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }
    
    func testCalculatePNL() {
        let userHolding = UserHoldingDataModel(symbol: "SBI", quantity: 100, ltp: 150.0, avgPrice: 100.0, close: 120)
        XCTAssertEqual(viewModel.calculatePNL(userDetails: userHolding), 5000.0)
    }
    
    func testCurrentSumCalculation() {
        XCTAssertEqual(viewModel.currentSum, 16500)
    }
    
    func testTotalInvestmentCalculation() {
        XCTAssertEqual(viewModel.totalInvestment, 11000)
    }
    
    func testTotalPNL() {
        XCTAssertEqual(viewModel.totalPNL, 5500)
    }
    
    func testTodaysPNL() {
        XCTAssertEqual(viewModel.todaysPNL, -3300)
    }
}
