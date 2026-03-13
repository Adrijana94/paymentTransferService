//
//  GetSuccessfulTransactionsUseCase.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 12. 3. 2026..
//

actor GetSuccessfulTransactionsUseCase {
    private let transactionsRepository: TransactionsRepositoryProtocol

    init(transactionsRepository: TransactionsRepositoryProtocol) {
        self.transactionsRepository = transactionsRepository
    }

    func execute() async -> [PaymentTransaction]? {
        await transactionsRepository.getSuccessfulTransactions()
    }
}
