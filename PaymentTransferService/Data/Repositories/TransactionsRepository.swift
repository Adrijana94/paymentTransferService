//
//  TransactionsRepository.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 12. 3. 2026..
//

actor TransactionsRepository: TransactionsRepositoryProtocol {
    private var transactions: [PaymentTransaction] = []
    
    func getSuccessfulTransactions() async -> [PaymentTransaction]? {
        transactions.filter( { $0.transactionStatus == .success })
    }
    
    func addTransaction(transaction: PaymentTransaction) async {
        transactions.append(transaction)
    }
}
