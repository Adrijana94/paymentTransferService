//
//  TransferMoneyUseCase.swift
//  TransferMoneyUseCase
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//
import Foundation

actor TransferMoneyUseCase {

    private let accountRepository: AccountRepositoryProtocol

    init(accountRepository: AccountRepositoryProtocol) {
        self.accountRepository = accountRepository
    }

    func execute(
        sourceId: Int,
        destinationId: Int,
        amount: Double?
    ) async throws {
        guard let transferAmount = amount, transferAmount > 0 else {
            throw TransferError.invalidAmount
        }

        guard let sourceAccount = await accountRepository.getAccount(id: sourceId) else {
            throw TransferError.noSourceAccount
        }

        guard let destinationAccount = await accountRepository.getAccount(id: destinationId) else {
            throw TransferError.noDestinationAccount
        }

        guard sourceAccount.balance >= transferAmount else {
            throw TransferError.insufficientFunds
        }

        let newSourceBalance = sourceAccount.balance - transferAmount
        let newDestBalance = destinationAccount.balance + transferAmount

        await accountRepository.updateBalance(accountId: sourceId, newBalance: newSourceBalance)
        await accountRepository.updateBalance(accountId: destinationId, newBalance: newDestBalance)
    }
}
