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
            
            let accountRepo = AccountRepository(accounts: [sourceAccount, destinationAccount])
            let transactionsRepo = TransactionsRepository()
            let transferUseCase = TransferMoneyUseCase(
                accountRepository: accountRepo,
                transactionsRepository: transactionsRepo
            )
            let getAccount = GetAccountUseCase(accountRepository: accountRepo)
            let successfulTransactionsUseCase = GetSuccessfulTransactionsUseCase(transactionsRepository: transactionsRepo)
            let viewModel = TransferViewModel(
                transferMoneyUseCase: transferUseCase,
                accountUseCase: getAccount,
                successfulTransactionsUseCase: successfulTransactionsUseCase,
                sourceId: Constants.sourceId,
                destId: Constants.destinationId
            )
            TransferView(
                viewModel: viewModel,
                amount: $amountValue
            )
        }
    }
}
