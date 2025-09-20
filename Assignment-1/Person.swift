//
//  Person.swift
//  Assignment-1
//
//  Created by Mannatpreet Singh Khurana on 2025-09-17.
//

import Foundation

class Person  {
  private var id: UUID
  private var name: String
  private var address: String
  private var province: String
  private var postalCode : String
  private(set) var accounts: [Account]

  init(name: String, address: String, province: String, postalCode: String) {
    self.id = UUID()
    self.name = name
    self.address = address
    self.province = province
    self.postalCode = postalCode
    self.accounts = []
  }
  
  func getId() -> UUID {
    return self.id
  }
  
  func createSavingsAccount() -> SavingsAccount {
    let savingsAccount = SavingsAccount(personId: id)
    accounts.append(savingsAccount)
    return savingsAccount
  }
  
  func createChequingAccount() -> ChequingAccount {
    let account = ChequingAccount(personId: self.id)
    self.accounts.append(account)
    return account
  }
  
  func listAccounts() -> [Account] {
    return accounts
  }
}
