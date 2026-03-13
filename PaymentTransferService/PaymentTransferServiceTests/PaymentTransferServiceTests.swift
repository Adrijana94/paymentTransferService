//
//  PaymentTransferServiceTests.swift
//  PaymentTransferServiceTests
//
//  Created by Adrijana Avalic on 10. 3. 2026..
//

import XCTest
@testable import PaymentTransferService

final class TransferMoneyUseCaseTests: XCTestCase {
    
    func test_invalidAmountThrows() async {
        let acc1 = Account(id: 1, balance: 100, firstName: "A", lastName: "A")
        let acc2 = Account(id: 2, balance: 50, firstName: "B", lastName: "B")
        let accRepo = MockAccountRepository(accounts: [acc1, acc2])
        let transaction1 = PaymentTransaction(
            amount: 1.0,
            source: acc1,
            destination: acc2,
            transactionStatus: .success
        )
        
        let transaction2 = PaymentTransaction(
            amount: 10.0,
            source: acc1,
            destination: acc2,
            transactionStatus: .failed
        )
        
        let transactionsRepo = MockTransactionsRepository(
            transactions: [transaction1, transaction2]
        )
        
        let useCase = TransferMoneyUseCase(
            accountRepository: accRepo,
            transactionsRepository: transactionsRepo
        )
        
        do {
            try await useCase.execute(sourceId: 1, destinationId: 2, amount: nil)
            XCTFail("Expected invalidAmount error")
        } catch let error as TransferError {
            XCTAssertEqual(error, .invalidAmount)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    func test_noSourceAccountThrows() async {
        let acc1 = Account(id: 2, balance: 50, firstName: "B", lastName: "B")
        
        let repo =  MockAccountRepository(accounts: [acc1])
        let transactionsRepo = MockTransactionsRepository(transactions: [])
        let useCase = TransferMoneyUseCase(accountRepository: repo, transactionsRepository: transactionsRepo)
        
        do {
            try await useCase.execute(sourceId: 1, destinationId: 2, amount: 10)
            XCTFail("Expected noSourceAccount error")
        } catch let error as TransferError {
            XCTAssertEqual(error, .noSourceAccount)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    func test_noDestinationAccountThrows() async {
        let acc1 = Account(id: 1, balance: 50, firstName: "B", lastName: "B")
        
        let repo =  MockAccountRepository(accounts: [acc1])
        let transactionsRepo = MockTransactionsRepository(transactions: [])
        let useCase = TransferMoneyUseCase(accountRepository: repo, transactionsRepository: transactionsRepo)
        
        do {
            try await useCase.execute(sourceId: 1, destinationId: 2, amount: 10)
            XCTFail("Expected noDestinationAccount error")
        } catch let error as TransferError {
            XCTAssertEqual(error, .noDestinationAccount)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    func test_insufficientFundsThrows() async {
        let acc1 = Account(id: 1, balance: 5, firstName: "A", lastName: "A")
        let acc2 = Account(id: 2, balance: 50, firstName: "B", lastName: "B")
        
        let repo = MockAccountRepository(accounts: [acc1, acc2])
        let transactionsRepo = MockTransactionsRepository(transactions: [])
        let useCase = TransferMoneyUseCase(accountRepository: repo, transactionsRepository: transactionsRepo)
        
        do {
            try await useCase.execute(sourceId: 1, destinationId: 2, amount: 10)
            XCTFail("Expected insufficientFunds error")
        } catch let error as TransferError {
            XCTAssertEqual(error, .insufficientFunds)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    func test_successfulTransferUpdateBalanceIsCalled() async {
        let acc1 = Account(id: 1, balance: 100, firstName: "A", lastName: "A")
        let acc2 = Account(id: 2, balance: 50, firstName: "B", lastName: "B")
        let repo = MockAccountRepository(accounts: [acc1, acc2])
        let transactionsRepo = MockTransactionsRepository(transactions: [])
        let useCase = TransferMoneyUseCase(accountRepository: repo, transactionsRepository: transactionsRepo)
        
        try? await useCase.execute(sourceId: 1, destinationId: 2, amount: 40)
    
        XCTAssertEqual(repo.updateBalanceIsCalled, 2)
    }
}
