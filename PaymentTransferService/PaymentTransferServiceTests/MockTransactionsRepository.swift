//
//  MockTransactionsRepository.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 12. 3. 2026..
//
@testable import PaymentTransferService

final class MockTransactionsRepository: TransactionsRepositoryProtocol {
    var addTransactionIsCalled: Int = 0
    private var transactions: [PaymentTransaction] = []

    init(transactions: [PaymentTransaction]) {
        self.transactions = transactions
    }
    
    func getSuccessfulTransactions() async -> [PaymentTransaction]? {
        transactions.filter( { $0.transactionStatus == .success } )
    }
    
    func addTransaction(transaction: PaymentTransaction) async {
         addTransactionIsCalled += 1
    }
}
