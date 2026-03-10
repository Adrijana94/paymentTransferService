//
//  TransferViewModel.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//
import Combine

class TransferViewModel: ObservableObject {
    var paymentProcessor: PaymentProcessorProtocol
    var sourceAccountId: Int
    var destinationAccountId: Int
    
    @Published var amountText: String = ""
    var amount: Double? {
        Double(amountText)
    }
    
    init(sourceAccountId: Int,
         destinationAccountId: Int,
         paymentProcessor: PaymentProcessorProtocol) {
        self.sourceAccountId = sourceAccountId
        self.destinationAccountId = destinationAccountId
        self.paymentProcessor = paymentProcessor
    }
    
    func performTransfer() {
        paymentProcessor.transfer(
            sourceId: sourceAccountId,
            destinationId: destinationAccountId,
            amount: amount
        )
    }
}
