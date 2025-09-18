//
//  SavingsAccount.swift
//  Assignment-1
//
//  Created by Mannatpreet Singh Khurana on 2025-09-17.
//
import Foundation

class SavingsAccount: Account {
    override func deposit(amount: Double, fromPerson: UUID? = nil) -> Bool {
        guard amount > 0 else {
            return false
        }
        
        let transaction = Transaction(amount: amount, transactionType: .income, fromPerson: fromPerson)
        transactions.append(transaction)
        return true
    }
    
    override func withdraw(amount: Double, toPerson: UUID? = nil, transactionCategory: TransactionCategory? = nil) -> Bool {
        guard amount > 0 else {
            return false
        }
        
        guard amount <= balance else {
            return false
        }
        
        let transaction = Transaction(amount: -amount, transactionType: .expense, fromPerson: getId(), toPerson: toPerson)
        transactions.append(transaction)
        return true
    }
}
