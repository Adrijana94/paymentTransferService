//
//  TransferError.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 10. 3. 2026..
//

enum TransferError: Error {
    case invalidAmount
    case noSourceAccount
    case noDestinationAccount
    case insufficientFunds
    
}
