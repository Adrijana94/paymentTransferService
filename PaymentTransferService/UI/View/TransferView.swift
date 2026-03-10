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
            Text("Source account info")
            TextField("Amount",
                      text: $viewModel.amountText)
            .keyboardType(.decimalPad)
            .textFieldStyle(.roundedBorder)
            
            Button("Transfer") {
                viewModel.performTransfer()
            }
            Text("Destination account info")
        }
        .padding()
    }
}


//
//#Preview {
//    @Binding var testAmount = 500.0
//    TransferView(
//        viewModel: TransferViewModel(
//                        paymentTransferService: PaymentTransferService()),
//                        amount: testAmount
//    )
//}
