//
//  Account.swift
//  Assignment-1
//
//  Created by Mannatpreet Singh Khurana on 2025-09-17.
//

import Foundation

class Account: Transactable {
  private let id: UUID
  var accountType: String {
    ""
  }
  private let personId: UUID
  private(set) var transactions: [Transaction]
  private var balance: Double {
    // closure(function) in swift
    transactions.reduce(0) { $0 + $1.amount }
  }
  
  init(personId: UUID) {
    self.id = UUID()
    self.personId = personId
    self.transactions = []
  }
  
  func getBalance() -> Double {
    return balance
  }
  
  func deposit(amount: Double, fromPerson: UUID? = nil) -> Bool {
    
    guard amount > 0 else {
      return false
    }
    
    let transaction = Transaction(
      amount: amount,
      transactionCategory: nil,
      transactionType: .income,
      fromPerson: fromPerson ?? id
    )
    addTransaction(transaction: transaction)
    return true
  }
  
  func withdraw(amount: Double, transactionCategory: TransactionCategory? = nil) -> Bool {
    
    guard amount > 0, amount <= balance else {
      return false
    }
    
    let transaction = Transaction(
      amount: -amount,
      transactionCategory: transactionCategory ?? .other,
      transactionType: .expense,
      fromPerson: id,
      toPerson: nil
    )
    addTransaction(transaction: transaction)
    return true
  }
  
  func transfer(amount: Double, to target: Account, category: TransactionCategory? = .other) -> Bool {
    guard self.withdraw(amount: amount, transactionCategory: category) else {
      return false
    }
    
    guard target.deposit(amount: amount, fromPerson: getId()) else {
      _ = deposit(amount: amount, fromPerson: getId())
      return false
    }
    
    return true
  }
  
  func addTransaction(transaction t: Transaction) {
    transactions.append(t)
  }
  
  func getId() -> UUID {
    return self.id
  }
  
  func listTransactions(filter: String? = nil) -> [Transaction] {
    switch filter {
    case "income":
      return transactions.filter { $0.transactionType == .income }
    case "expense":
      return transactions.filter { $0.transactionType == .expense }
    default:
      return transactions
    }
  }
}
