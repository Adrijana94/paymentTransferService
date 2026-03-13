//
//  PaymentTransaction.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 12. 3. 2026..
//
import Foundation

nonisolated
enum TransactionStatus {
    case success
    case failed
}

nonisolated
struct PaymentTransaction: Identifiable {
    let id = UUID()
    var amount: Double
    var source: Account
    var destination: Account
    var transactionStatus: TransactionStatus
    
    init(amount: Double,
         source: Account,
         destination: Account,
         transactionStatus: TransactionStatus
    ) {
        self.amount = amount
        self.source = source
        self.destination = destination
        self.transactionStatus = transactionStatus
    }
}
