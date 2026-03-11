//
//  AccountStorage.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//
import Foundation

actor AccountStorage: AccountStorageProtocol {
    private var accounts: [Account]
    
    init(accounts: [Account]) {
        self.accounts = accounts
    }
    
    func getAccount(id: Int) -> Account? {
        accounts.filter { account in
            account.id == id
        }.first
    }
    
    func updateAccount(id: Int, balance: Double) {
        let index = accounts.firstIndex { account in
            account.id == id
        }
        
        guard let indexA = index,
              indexA <= accounts.count - 1 else {
                return
        }
        accounts[indexA].balance += balance
        print("Account \(accounts[indexA].firstName), balance: \(accounts[indexA].balance)")
    }
    
    func transfer(
        sourceId: Int,
        destinationId: Int,
        amount: Double?
    ) throws {
        print("Transfer \(amount ?? 0.0) from account: \(sourceId) to account: \(destinationId)")
        
        guard let amountToTranfer = amount,
              amountToTranfer > 0.0 else {
            throw TransferError.invalidAmount
        }
        
        guard let sourceAccount = getAccount(id: sourceId) else {
            throw TransferError.noSourceAccount
        }
        
        guard let _ = getAccount(id: destinationId) else {
            throw TransferError.noDestinationAccount
        }
        
        guard sourceAccount.balance >= amountToTranfer else {
            throw TransferError.insufficientFunds
        }
        
        updateAccount(id: sourceId, balance: -amountToTranfer)
        updateAccount(id: destinationId, balance: amountToTranfer)
    }
}
