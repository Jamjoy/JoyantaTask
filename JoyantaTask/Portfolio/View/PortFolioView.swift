//
//  PortFolioView.swift
//  JoyantaTask
//
//  Created by Joyanta Mondal on 15/11/25.
//

import SwiftUI

enum SelectedPortfolioType {
    case positions
    case holding
}

struct PortFolioView: View {
    @State private var selectedPortfolioType: SelectedPortfolioType = .holding
    @State private var showPLSheet: Bool = false
    
    @StateObject private var portfolioViewModel: PortfolioViewModel = PortfolioViewModel()
    
    var body: some View {
        VStack(alignment: .leading) {
            
            portFolioHeaderView()
            
            portfolioOptionsTabSelectionView()
            
            dividerView()
            
            if selectedPortfolioType == .holding {
                holdingView()
                userPNLDetailsView()
            } else {
                positionsView()
            }
        }
        .onAppear {
            fetchData()
        }
    }
    
    @ViewBuilder
    private func portfolioOptionsTabSelectionView() -> some View {
        HStack {
            portfolioOptionsType(title: "POSITIONS", isActive: selectedPortfolioType == .positions) {
                selectedPortfolioType = .positions
            }
            
            Spacer()
            
            portfolioOptionsType(title: "HOLDINGS", isActive: selectedPortfolioType == .holding) {
                selectedPortfolioType = .holding
            }
        }
    }
    
    @ViewBuilder
    private func portfolioOptionsType(title: String, isActive: Bool, action: @escaping ()-> Void) -> some View {
        Button {
            action()
        } label: {
            VStack {
                Text(title)
                    .fontWeight(.bold)
                
                Divider()
                    .frame(height: 1)
                    .background(isActive ? .black : .gray)
                    .padding(.horizontal, 30)
            }
        }
        .foregroundStyle(isActive ? .black : .gray)
    }
    
    @ViewBuilder
    private func portFolioHeaderView() -> some View {
        HStack(alignment: .center, spacing: 15) {
            Image(systemName: "person.circle")
            
            Text("Portfolio")
                .font(.title2)
                .fontWeight(.bold)
            
            Spacer()
            
            Image(systemName: "arrow.up.arrow.down")
            
            Divider()
                .frame(height: 30)
                .background(.white)
            
            Image(systemName: "magnifyingglass")
        }
        .bold()
        .padding(.horizontal, 15)
        .padding(.vertical, 10)
        .foregroundStyle(.white)
        .background(Color.accentColor)
    }
    
    @ViewBuilder
    private func dividerView() -> some View {
        Divider()
            .frame(height: 1)
            .frame(maxWidth: .infinity)
            .background(.gray.opacity(0.6))
    }
    
    @ViewBuilder
    private func positionsView() -> some View {
        VStack {
            Spacer()
            // Empty View
        }
    }
    
    @ViewBuilder
    private func holdingView() -> some View {
        ScrollView(.vertical) {
            VStack(alignment: .leading) {
                if let userHoldings = portfolioViewModel.portfolioResponseModel?.data?.userHolding {
                    ForEach(userHoldings, id: \.self) { value in
                        stockDetailsCellView(value)
                    }
                }
            }.padding(.all, 16.0)
        }
    }
    
    @ViewBuilder
    private func stockDetailsCellView(_ userHoldingDetail: UserHoldingDataModel) -> some View {
        VStack(alignment: .leading) {
            VStack(spacing: 16) {
                HStack(alignment: .center) {
                    Text(userHoldingDetail.symbol)
                        .font(.headline)
                    
                    Spacer()
                    Text("LTP: ₹\(String(format: "%.2f", userHoldingDetail.ltp))")
                        .font(.subheadline)
                }
                
                HStack(alignment: .center) {
                    HStack {
                        Text("NET QTY: ")
                            .foregroundStyle(.gray)
                        Text("\(userHoldingDetail.quantity)")
                            .bold()
                            .font(.subheadline)
                    }
                    
                    Spacer()
                    
                    Text("P&L:")
                        .foregroundStyle(.gray)
                    
                    profitLossText(amount: portfolioViewModel.calculatePNL(userDetails: userHoldingDetail))
                }
            }
            Divider()
                .foregroundStyle(.black)
        }
    }
    
    @ViewBuilder private func profitLossText(amount: Double) -> some View {
        if amount >= 0 {
            Text("₹\(String(format: "%.2f", amount))")
                .font(.headline)
                .foregroundStyle(.green)
        } else {
            Text("-₹\(String(format: "%.2f", abs(amount)))")
                .font(.headline)
                .foregroundStyle(.red)
        }
    }
    
    @ViewBuilder
    private func userPNLDetailsView() -> some View {
        VStack(spacing: 12.0) {
            if showPLSheet {
                VStack(spacing: 24.0) {
                    profitLossCellView(keyName: "Current value*",
                                       keyValue: portfolioViewModel.currentSum)
                    profitLossCellView(keyName: "Total investment*",
                                       keyValue: portfolioViewModel.totalInvestment)
                    profitLossCellView(keyName: "Today's Profit & Loss*",
                                       keyValue: portfolioViewModel.todaysPNL,
                                       shouldHighlight: true)
                    
                    Divider()
                        .frame(height: 1)
                        .background(.gray)
                }
            }
            
            HStack {
                HStack {
                    Text("Profit & Loss*")
                    Button {
                        showPLSheet.toggle()
                    } label: {
                        showPLSheet ? Image(systemName: "chevron.down") : Image(systemName: "chevron.up")
                    }
                }
                
                Spacer()
                
                profitLossText(amount: portfolioViewModel.totalPNL)
                
            }
        }.padding(.all, 16)
            .foregroundStyle(.black)
            .background(
                Rectangle()
                    .foregroundStyle(.gray.opacity(0.2))
                    .cornerRadius(8.0))
    }
    
    @ViewBuilder
    private func profitLossCellView(keyName: String, keyValue: Double, shouldHighlight: Bool = false) -> some View {
        HStack {
            Text(keyName)
                .font(.subheadline)
            
            Spacer()
            
            if shouldHighlight {
                profitLossText(amount: keyValue)
            } else {
                Text("₹\(String(format: "%.2f", keyValue))")
                    .foregroundStyle(.black)
            }
        }
    }
    
    private func fetchData() {
        Task {
            do {
                try await portfolioViewModel.fetchDataForLandingPage()
            } catch {
                print(error)
            }
        }
    }
}

#Preview {
    PortFolioView()
}
