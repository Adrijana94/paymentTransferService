//
//  GetAccountUseCase.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 12. 3. 2026..
//

actor GetAccountUseCase {

    private let accountRepository: AccountRepositoryProtocol

    init(accountRepository: AccountRepositoryProtocol) {
        self.accountRepository = accountRepository
    }

    func execute(id: Int) async -> Account? {
        await accountRepository.getAccount(id: id)
    }
}
