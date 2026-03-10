//
//  PaymentProcessor.swift
//  PaymentProcessor
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//
import Foundation

protocol PaymentProcessorProtocol {
    func transfer(
        sourceId: Int,
        destinationId: Int,
        amount: Double?
    )
}

class PaymentProcessor: PaymentProcessorProtocol {
    
    var accountsRepository: AccountsRepositoryProtocol
    
    
    init(accountsRepository: AccountsRepositoryProtocol) {
        self.accountsRepository = accountsRepository
    }
    
    func transfer(sourceId: Int, destinationId: Int, amount: Double?) {
        print("Transfer \(amount ?? 0.0) from account: \(sourceId) to account: \(destinationId)")
    }
}
