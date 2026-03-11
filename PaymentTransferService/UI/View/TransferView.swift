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
        VStack {
            Text("Source account info: \(viewModel.sourceAccountInfo.0),  \(viewModel.sourceAccountInfo.1)")
            TextField("Amount",
                      text: $viewModel.amountText)
            .keyboardType(.decimalPad)
            .textFieldStyle(.roundedBorder)
            
            Button("Transfer") {
                Task {
                    viewModel.performTransfer()
                }
            }
            Text("Source account info: \(viewModel.destinationAccountInfo.0),  \(viewModel.destinationAccountInfo.1)")
            
            if !viewModel.errorMessage.isEmpty {
                Text("Error: \(viewModel.errorMessage)")
            }
        }
        .padding()
        .task {
            await viewModel.accountInfos()
        }
    }
}
