//
//  AccountRepositoryProtocol.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//

protocol AccountRepositoryProtocol {
    func getAccount(id: Int) async -> Account?
    func updateBalance(accountId: Int, newBalance: Double) async 
}
