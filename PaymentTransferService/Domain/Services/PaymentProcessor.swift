//
//  PaymentProcessor.swift
//  PaymentProcessor
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//
import Foundation

protocol PaymentProcessorProtocol: Actor {
    func transfer(
        sourceId: Int,
        destinationId: Int,
        amount: Double?
    ) async throws
    
    func accountInfo(
        id: Int
    ) async -> Account?
}

actor PaymentProcessor: PaymentProcessorProtocol {
    let accountStorage: AccountStorageProtocol
    
    init(accountStorage: AccountStorageProtocol) {
        self.accountStorage = accountStorage
    }
    
    func transfer(
        sourceId: Int,
        destinationId: Int,
        amount: Double?
    ) async throws {
        print("Transfer \(amount ?? 0.0) from account: \(sourceId) to account: \(destinationId)")
        try await accountStorage.transfer(
            sourceId: sourceId,
            destinationId: destinationId,
            amount: amount
        )
    }
    
    func accountInfo(
        id: Int
    ) async -> Account? {
        await accountStorage.getAccount(id: id)
    }
}
