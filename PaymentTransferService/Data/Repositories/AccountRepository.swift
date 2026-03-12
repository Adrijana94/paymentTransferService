//
//  AccountRepository.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//
import Foundation

actor AccountRepository: AccountRepositoryProtocol {

    private var accounts: [Account]

    init(accounts: [Account]) {
        self.accounts = accounts
    }

    func getAccount(id: Int) -> Account? {
        accounts.first { $0.id == id }
    }

    func updateBalance(accountId: Int, newBalance: Double) {
        guard let index = accounts.firstIndex(where: { $0.id == accountId }) else {
            return
        }
        accounts[index].balance = newBalance
    }
}
