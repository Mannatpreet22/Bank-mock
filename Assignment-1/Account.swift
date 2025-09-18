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
    var balance: Double {
        // closure(function) in swift
            transactions.reduce(0) { $0 + $1.amount }
        }
    
    init(name personName: String) {
        self.id = UUID()
        self.personName = personName
        self.transactions = []
    }
    
    func deposit(amount: Double, fromPerson: UUID? = nil) -> Bool {
        guard amount > 0 else {
            return false
        }
        
        let transaction = Transaction(amount: amount, transactionType: .income, fromPerson: fromPerson)
        transactions.append(transaction)
        return true
    }
    
    func withdraw(amount: Double, toPerson: UUID? = nil, transactionCategory: TransactionCategory? = nil) -> Bool {
        guard amount > 0 else {
            return false
        }
        
        guard amount <= balance else {
            return false    
        }
        
        let transaction = Transaction(amount: -amount, transactionType: .expense, fromPerson: self.id, toPerson: toPerson)
        transactions.append(transaction)
        return true
    }
    
    func getId() -> UUID {
        return self.id
    }
}
