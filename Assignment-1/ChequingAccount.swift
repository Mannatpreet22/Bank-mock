//
//  ChequingAccount.swift
//  Assignment-1
//
//  Created by Mannatpreet Singh Khurana on 2025-09-19.
//

import Foundation

class ChequingAccount: Account {
  override var accountType: String {
    "Chequing Account"
  }
  private let overdraftLimit: Double = 300
  
  override func withdraw(amount: Double, transactionCategory: TransactionCategory? = nil) -> Bool {
    guard amount > 0, getBalance() - amount >= -overdraftLimit else {
      return false
    }
    
    let transaction = Transaction(
      amount: -amount,
      transactionCategory: transactionCategory ?? .other,
      transactionType: .expense,
      fromPerson: getId(),
      toPerson: nil
    )
    addTransaction(transaction: transaction)
    return true
  }
}
