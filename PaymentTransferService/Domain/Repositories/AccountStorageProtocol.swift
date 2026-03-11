//
//  AccountStorageProtocol.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//

protocol AccountStorageProtocol: Actor {
    func getAccount(id: Int) -> Account?
    func updateAccount(id: Int, balance: Double)
    func transfer(
        sourceId: Int,
        destinationId: Int,
        amount: Double?
    ) throws
}
