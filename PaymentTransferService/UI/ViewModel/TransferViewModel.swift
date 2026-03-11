//
//  TransferViewModel.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//
import Combine

class TransferViewModel: ObservableObject {
    @Published var sourceAccountInfo: (String, Double) = ("", 0.0)
    @Published var destinationAccountInfo: (String, Double) = ("", 0.0)
    @Published var amountText: String = ""
    @Published var errorMessage: String = ""
    
    var sourceAccountId: Int
    var destinationAccountId: Int
    var paymentProcessor: PaymentProcessorProtocol
    var accountStorage: AccountStorageProtocol
    
    var amount: Double? {
        Double(amountText)
    }
    
    enum Constants {
        static let invalidAmount = "Warning - invalidAmount"
        static let noSourceAccount = "Warning - noSourceAccount"
        static let noDestinationAccount = "Warning - noDestinationAccount"
        static let insufficientFunds = "Warning - insufficientFunds"
    }
    
    init(sourceAccountId: Int,
         destinationAccountId: Int,
         accountStorage: AccountStorageProtocol,
         paymentProcessor: PaymentProcessorProtocol) {
        self.sourceAccountId = sourceAccountId
        self.destinationAccountId = destinationAccountId
        self.accountStorage = accountStorage
        self.paymentProcessor = paymentProcessor
    }
    
    func performTransfer() {
        Task {
            do {
                try await paymentProcessor.transfer(
                    sourceId: sourceAccountId,
                    destinationId: destinationAccountId,
                    amount: amount
                )
            } catch TransferError.invalidAmount  {
                errorMessage = Constants.invalidAmount
            } catch TransferError.noSourceAccount  {
                errorMessage = Constants.noSourceAccount
            } catch TransferError.noDestinationAccount  {
                errorMessage = Constants.noDestinationAccount
            } catch TransferError.insufficientFunds  {
                errorMessage = Constants.insufficientFunds
            }
          await accountInfos()
        }
    }
    
    func accountInfos() async {
        sourceAccountInfo = await (paymentProcessor.accountInfo(id: sourceAccountId)?.firstName ?? "testAna", paymentProcessor.accountInfo(id: sourceAccountId)?.balance ?? 330)
        
        destinationAccountInfo = await (paymentProcessor.accountInfo(id: destinationAccountId)?.firstName ?? "testAna", paymentProcessor.accountInfo(id: destinationAccountId)?.balance ?? 330)
    }
}
