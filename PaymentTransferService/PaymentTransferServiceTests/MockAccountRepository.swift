//
//  MockAccountRepository.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 12. 3. 2026..
//

@testable import PaymentTransferService

final class MockAccountRepository: AccountRepositoryProtocol {
    var updateBalanceIsCalled = 0
    private var accounts: [Account]
    
    init(accounts: [Account]) {
        self.accounts = accounts
    }
    
    func getAccount(id: Int) async -> Account? {
        accounts.first { $0.id == id }
    }
    
    func updateBalance(accountId: Int, newBalance: Double) {
        updateBalanceIsCalled += 1
    }
    
    func balance(for id: Int) -> Double? {
        accounts.first { $0.id == id }?.balance
    }
}
