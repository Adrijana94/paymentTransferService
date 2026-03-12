//
//  TransferViewModel.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//
import Combine

@MainActor
final class TransferViewModel: ObservableObject {
    @Published var amountText: String = ""
    @Published var errorMessage: String = ""
    @Published var sourceInfo: (firstName: String, lastName: String, balance: Double) = ("", "", 0.0)
    @Published var destinationInfo: (firstName: String, lastName: String, balance: Double) = ("", "", 0.0)
    @Published var isLoading = false

    private let transferMoneyUseCase: TransferMoneyUseCase
    private let getAccountUseCase: GetAccountUseCase
    private let sourceId: Int
    private let destId: Int
    
    var amount: Double? {
        Double(amountText)
    }

    init(
        transferMoneyUseCase: TransferMoneyUseCase,
        getAccountUseCase: GetAccountUseCase,
        sourceId: Int,
        destId: Int
    ) {
        self.transferMoneyUseCase = transferMoneyUseCase
        self.getAccountUseCase = getAccountUseCase
        self.sourceId = sourceId
        self.destId = destId
    }

    func transfer() async {
        isLoading = true
        defer { isLoading = false }

        do {
            try await transferMoneyUseCase.execute(
                sourceId: sourceId,
                destinationId: destId,
                amount: amount
            )
            await sourceInfo()
            await destinationInfo()
            
        } catch let error as TransferError {
            errorMessage = mapError(error)
        } catch {
            errorMessage = "Unknown error occurred"
        }
    }

    private func mapError(_ error: TransferError) -> String {
        switch error {
        case .invalidAmount: return "Error - Invalid transfer amount!"
        case .noSourceAccount: return "Error - Source account not found!"
        case .noDestinationAccount: return "Error - Destination account not found!"
        case .insufficientFunds: return "Error - Insufficient funds!"
        }
    }
    
    func sourceInfo() async {
        guard let source = await getAccountUseCase.execute(id: sourceId) else {
            errorMessage = mapError(.noSourceAccount)
            return
        }
        sourceInfo = (source.firstName, source.lastName, source.balance)
    }
    
    func destinationInfo() async {
        guard let destination = await getAccountUseCase.execute(id: destId) else {
            errorMessage = mapError(.noDestinationAccount)
            return
        }
        destinationInfo = (destination.firstName, destination.lastName, destination.balance)
    }
}
