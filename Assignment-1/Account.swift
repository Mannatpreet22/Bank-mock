//
//  Account.swift
//  Assignment-1
//
//  Created by Mannatpreet Singh Khurana on 2025-09-17.
//

import Foundation

enum BankAccount {
    case savings
    case chequing
    case business
    case investment
    case student
    case joint
}

class Account {
    private var id: UUID
    var accountName : String
    var accountType : BankAccount
    private(set) var transactions: [Transaction]
    var balance: Double {
        var total = 0.0
        for i in transactions {
            total += i.amount
        }
        
        return total < 0 ? 0 : total
    }
    
    init(accountName: String, accountType: BankAccount) {
        self.id = UUID()
        self.accountName = accountName
        self.accountType = accountType
        self.transactions = []
    }
}

class AccountManager {
    private(set) var accounts: [Account] = []
    
    func addAccount(name accountName: String, type accountType: BankAccount) -> Void {
        var account = Account(name, type)
        accounts.append(account)
    }
     
    
    
    
}
