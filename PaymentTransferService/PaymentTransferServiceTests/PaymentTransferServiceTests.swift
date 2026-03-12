//
//  PaymentTransferServiceTests.swift
//  PaymentTransferServiceTests
//
//  Created by Adrijana Avalic on 10. 3. 2026..
//

import XCTest
@testable import PaymentTransferService

actor MockAccountRepository: AccountRepositoryProtocol {
    private var accounts: [Account]

    init(accounts: [Account]) {
        self.accounts = accounts
    }

    func getAccount(id: Int) -> Account? {
        accounts.first { $0.id == id }
    }

    func updateBalance(accountId: Int, newBalance: Double) {
        guard let idx = accounts.firstIndex(where: { $0.id == accountId }) else { return }
        accounts[idx].balance = newBalance
    }
    
    func balance(for id: Int) -> Double? {
        accounts.first { $0.id == id }?.balance
    }
}


final class TransferMoneyUseCaseTests: XCTestCase {
    
    func testInvalidAmountThrows() async {
        let repo = await MockAccountRepository(accounts: [
            Account(id: 1, balance: 100, firstName: "A", lastName: "A"),
            Account(id: 2, balance: 50, firstName: "B", lastName: "B")
        ])
        let useCase = TransferMoneyUseCase(accountRepository: repo)
        
        do {
            try await useCase.execute(sourceId: 1, destinationId: 2, amount: nil)
            XCTFail("Expected invalidAmount error")
        } catch let error as TransferError {
            XCTAssertEqual(error, .invalidAmount)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    func testNoSourceAccountThrows() async {
        let repo = MockAccountRepository(accounts: [
            await Account(id: 2, balance: 50, firstName: "B", lastName: "B")
        ])
        let useCase = TransferMoneyUseCase(accountRepository: repo)
        
        do {
            try await useCase.execute(sourceId: 1, destinationId: 2, amount: 10)
            XCTFail("Expected noSourceAccount error")
        } catch let error as TransferError {
            XCTAssertEqual(error, .noSourceAccount)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    func testNoDestinationAccountThrows() async {
        let repo = MockAccountRepository(accounts: [
            await Account(id: 1, balance: 100, firstName: "A", lastName: "A")
        ])
        let useCase = TransferMoneyUseCase(accountRepository: repo)
        
        do {
            try await useCase.execute(sourceId: 1, destinationId: 2, amount: 10)
            XCTFail("Expected noDestinationAccount error")
        } catch let error as TransferError {
            XCTAssertEqual(error, .noDestinationAccount)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    func testInsufficientFundsThrows() async {
        let repo = MockAccountRepository(accounts: [
            await Account(id: 1, balance: 5, firstName: "A", lastName: "A"),
            await Account(id: 2, balance: 50, firstName: "B", lastName: "B")
        ])
        let useCase = TransferMoneyUseCase(accountRepository: repo)
        
        do {
            try await useCase.execute(sourceId: 1, destinationId: 2, amount: 10)
            XCTFail("Expected insufficientFunds error")
        } catch let error as TransferError {
            XCTAssertEqual(error, .insufficientFunds)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    func testSuccessfulTransferUpdatesBalances() async {
        let repo = MockAccountRepository(accounts: [
            await Account(id: 1, balance: 100, firstName: "A", lastName: "A"),
            await Account(id: 2, balance: 50, firstName: "B", lastName: "B")
        ])
        let useCase = TransferMoneyUseCase(accountRepository: repo)
        
        try? await useCase.execute(sourceId: 1, destinationId: 2, amount: 40)
        
        let srcBal = await repo.balance(for: 1) ?? -1
        let dstBal = await repo.balance(for: 2) ?? -1
        
        XCTAssertEqual(srcBal, 60)
        XCTAssertEqual(dstBal, 90)
    }
}
