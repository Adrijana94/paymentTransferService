//
//  Account.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 9. 3. 2026..
//

struct Account: Identifiable {
    let id: Int
    var balance: Double
    var firstName: String
    var lastName: String
    
    init(id: Int, balance: Double, firstName: String, lastName: String) {
        self.id = id
        self.balance = balance
        self.firstName = firstName
        self.lastName = lastName
    }
}
