//
//  SavingsAccount.swift
//  Assignment-1
//
//  Created by Mannatpreet Singh Khurana on 2025-09-17.
//
import Foundation

class SavingsAccount: Account {
  override var accountType: String {
    "Savings Account"
  }
  private let withdrawalFee: Double = 2.0

  override func withdraw(amount: Double, transactionCategory: TransactionCategory? = nil) -> Bool {
    let total: Double = amount + withdrawalFee
    
    if super.withdraw(amount: total) {
      return true
    }
    return false
  }
}
