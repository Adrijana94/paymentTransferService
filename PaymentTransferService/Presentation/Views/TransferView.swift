//
//  TransferView.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//

import SwiftUI

struct TransferView: View {
    @ObservedObject var viewModel: TransferViewModel
    @Binding var amount: Double
    
    var body: some View {
        ZStack(alignment: .center) {
            Color.gray
            VStack(spacing: 0) {
                accountView(
                    accType: "Source",
                    firstName: "\(viewModel.sourceInfo.firstName)",
                    lastName: "\(viewModel.sourceInfo.lastName)",
                    balance: "\(viewModel.sourceInfo.balance)"
                )
                .padding(.bottom, 40)
                
                TextField("amount",
                          text: $viewModel.amountText)
                .keyboardType(.decimalPad)
                .textFieldStyle(.roundedBorder)
                .frame(width: 200)
                .padding(.bottom, 10)
                
                Button("TRANSFER") {
                    Task {
                        await viewModel.transferAndRefresh()
                    }
                }
                .foregroundStyle(.white)
                .padding(.vertical, 10)
                .padding(.horizontal, 20)
                .background(.blue)
                .cornerRadius(8)
                
                accountView(
                    accType: "Destination",
                    firstName: "\(viewModel.destinationInfo.firstName)",
                    lastName: "\(viewModel.destinationInfo.lastName)",
                    balance: "\(viewModel.destinationInfo.balance)"
                )
                .padding(.top, 40)
                
                if !viewModel.errorMessage.isEmpty {
                    Text("\(viewModel.errorMessage)")
                        .foregroundStyle(.red)
                        .padding(.vertical, 5)
                        .padding(.horizontal, 10)
                        .background(.orange)
                        .cornerRadius(8)
                        .padding(.top, 50)
                }
                
                LazyVStack(spacing: 5) {
                    ForEach(viewModel.transactions) { paymentTransaction in
                        transactionView(transaction: paymentTransaction)
                    }
                }
                .padding(.top, 40)
                
                Spacer()
            }
            .padding(.top, 100)
            
        }
        .ignoresSafeArea(.all)
        .task {
            await viewModel.sourceInfo()
            await viewModel.destinationInfo()
        }
    }
    
    func accountView(accType: String, firstName: String, lastName: String, balance: String) -> some View {
        VStack {
            Text(accType)
            Text("Name: \(firstName) \(lastName)")
            Text("Balance: \(balance)")
        }
        .accountViewStyle()
    }
    
    func transactionView(transaction: PaymentTransaction) -> some View {
        VStack(alignment: .leading,) {
            Text("Destination: \(transaction.destination.firstName) \(transaction.destination.lastName)")
            Text("Amount: \(transaction.amount, specifier: "%.1f")")
        }
        .padding()
        .background(.yellow)
    }
}
