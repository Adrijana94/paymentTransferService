//
//  AccountsRepository.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//
import Foundation
class AccountsRepository: AccountsRepositoryProtocol {
    var accounts: [Account]
    
    init(accounts: [Account]) {
        self.accounts = accounts
    }
}
