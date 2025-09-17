//
//  Account.swift
//  Assignment-1
//
//  Created by Mannatpreet Singh Khurana on 2025-09-17.
//

import Foundation

class Account {
    private var id: UUID
    var personName : String
    private(set) var transactions: [Transaction]
    var balance: Double
    
    init(name personName: String) {
        self.id = UUID()
        self.personName = personName
        self.transactions = []
        self.balance = 0.0
    }
}
