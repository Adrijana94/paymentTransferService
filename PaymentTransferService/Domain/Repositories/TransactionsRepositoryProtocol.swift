//
//  TransactionsRepositoryProtocol.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 12. 3. 2026..
//

protocol TransactionsRepositoryProtocol {
    func getSuccessfulTransactions() async -> [PaymentTransaction]?
    func addTransaction(transaction: PaymentTransaction) async
}
