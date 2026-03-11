//
//  PaymentTransferServiceApp.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 10. 3. 2026..
//

import SwiftUI

@main
struct PaymentTransferServiceApp: App {
    enum Constants  {
        static let sourceId = 123
        static let destinationId = 456
    }
    @State private var amountValue: Double = 0.0
    
    var body: some Scene {
        WindowGroup {
            let sourceAccount = Account(id: Constants.sourceId,
                                        balance: 123456789,
                                        firstName: "Rafael",
                                        lastName: "Nadal"
            )
            let destinationAccount = Account(id: Constants.destinationId,
                                             balance: 987654321,
                                             firstName: "Novak",
                                             lastName: "Djokovic"
            )
            
            let accountStorage = AccountStorage(accounts: [sourceAccount, destinationAccount])
            let paymentService = PaymentProcessor(accountStorage: accountStorage)
            let viewModel = TransferViewModel(
                sourceAccountId: Constants.sourceId,
                destinationAccountId: Constants.destinationId,
                accountStorage: accountStorage,
                paymentProcessor: paymentService)
            TransferView(
                viewModel: viewModel,
                amount: $amountValue
            )
        }
    }
}
