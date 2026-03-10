//
//  PaymentTransferServiceApp.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 10. 3. 2026..
//

import SwiftUI

@main
struct PaymentTransferServiceApp: App {
    @State private var amountValue: Double = 0.0
    
    var body: some Scene {
        WindowGroup {
            let sourceAccount = Account(id: 123,
                                        balance: 123456789.0,
                                        firstName: "Rafael",
                                        lastName: "Nadal"
            )
            let destinationAccount = Account(id: 456,
                                             balance: 987654321.0,
                                             firstName: "Novak",
                                             lastName: "Djokovic"
            )
            
            let accountsRepository = AccountsRepository(accounts: [sourceAccount, destinationAccount])
            let paymentService = PaymentProcessor(accountsRepository: accountsRepository)
            let viewModel = TransferViewModel(
                sourceAccountId: 1234,
                destinationAccountId: 456,
                paymentProcessor: paymentService)
            TransferView(
                viewModel: viewModel,
                amount: $amountValue
            )
        }
    }
}
