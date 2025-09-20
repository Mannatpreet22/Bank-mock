//
//  main.swift
//  Assignment-1
//
//  Created by Mannatpreet Singh Khurana on 2025-09-17.
//

import Foundation


func handleDeposit(for account: Transactable & Account, fromPerson: UUID) {
  print("Enter deposit amount:")
  if let amtStr = readLine(), let amount = Double(amtStr) {
    if account.deposit(amount: amount, fromPerson: fromPerson) {
      print("Deposited $\(amount). New Balance: $\(account.getBalance())")
    } else {
      print("Deposit failed.")
    }
  }
}

func handleWithdraw(for account: Transactable & Account) {
  print("Enter withdrawal amount:")
  if let amtStr = readLine(), let amt = Double(amtStr) {
    print("Enter category (food, rent, sub, travel, util, other):")
    let catInput = readLine() ?? "other"
    let category = TransactionCategory(rawValue: catInput) ?? .other
    
    if account.withdraw(amount: amt, transactionCategory: category) {
      print("Withdrew $\(amt). New Balance: $\(account.getBalance())")
    } else {
      print("Withdrawal failed.")
    }
  }
}

print("=== Personal Finance Tracker ===")

// Create Persons
let mannat = Person(name: "Mannatpreet Singh Khurana",
                    address: "123 Street",
                    province: "ON",
                    postalCode: "A1B2C3")

let john = Person(name: "John Doe",
                  address: "456 Street",
                  province: "ON",
                  postalCode: "A1B2C3")

// Add accounts
let savings = mannat.createSavingsAccount()
let chequing = mannat.createChequingAccount()

let savings2 = john.createSavingsAccount()
let chequing2 = john.createChequingAccount()

// Main loop
var running = true

while running {
  print("""
          
          \n--- Main Menu ---
          1. Deposit
          2. Withdraw
          3. View Accounts
          4. View Transactions
          5. Transfer (Mannat → John)
          6. Exit
          Choose an option:
          """)
  
  guard let choice = readLine(), let option = Int(choice) else {
    print("Invalid input. Please enter a number.")
    continue
  }
  
  switch option {
  case 1:
    print("Deposit into (1) Savings or (2) Chequing?")
    let accChoice = readLine()
    if accChoice == "1" {
      handleDeposit(for: savings, fromPerson: mannat.getId())
    } else if accChoice == "2" {
      handleDeposit(for: chequing, fromPerson: mannat.getId())
    }
    else {
      print("Invalid input. Please enter a number.")
      continue
    }
    
  case 2:
    print("Withdraw from (1) Savings or (2) Chequing?")
    let accChoice = readLine()
    if accChoice == "1" {
      handleWithdraw(for: savings)
    } else if accChoice == "2"{
      handleWithdraw(for: chequing)
    }
    else {
      print("Invalid input. Please enter a number.")
      continue
    }
    
  case 3:
    print("\n--- Account Balances ---")
    print("Savings Balance: $\(savings.getBalance())")
    print("Chequing Balance: $\(chequing.getBalance())")
    
  case 4:
    print("\n--- Transaction History ---")
    print("View (1) Income, (2) Expense or Both?")
    let filterChoice = readLine()
    
    var filter: String? = nil
    if filterChoice == "1" {
      filter = "income"
    } else if filterChoice == "2" {
      filter = "expense"
    }
    
    for account in mannat.listAccounts() {
      if account is SavingsAccount {
        print("\nSavings Account: \(account.getId())")
      } else if account is ChequingAccount {
        print("\nChequing Account: \(account.getId())")
      }
      
      let filteredTransactions = account.listTransactions(filter: filter)
      if filteredTransactions.isEmpty {
        print("  No transactions found.")
      } else {
        for t in filteredTransactions {
          print("- \(t.transactionType.rawValue.capitalized) "
                + "$\(t.amount) "
                + "(\(t.transactionCategory?.rawValue ?? "other")) "
                + "on \(t.date.formatted())")
        }
      }
    }
    
    
  case 5:
    print("Transfer from (1) Savings or (2) Chequing?")
    if let fromChoice = readLine() {
      print("Enter transfer amount:")
      if let amtStr = readLine(), let amt = Double(amtStr) {
        if fromChoice == "1" {
          if savings.transfer(amount: amt, to: chequing2) {
            print("Transferred $\(amt) from Mannat’s Savings → John’s Chequing.")
            print("Savings Balance: $\(savings.getBalance())")
            print("Chequing Balance: $\(chequing2.getBalance())")
          } else {
            print("Transfer failed.")
          }
        } else if fromChoice == "2" {
          if chequing.transfer(amount: amt, to: savings2) {
            print("Transferred $\(amt) from Mannat’s Chequing → John’s Savings.")
            print("Mannat’s Chequing Balance: $\(chequing.getBalance())")
            print("John’s Savings Balance: $\(savings2.getBalance())")
          } else {
            print("Transfer failed.")
          }
          
        } else {
          print("Invalid choice.")
        }
      }
    }
    
  case 6:
    running = false
    print("Exiting program. Goodbye!")
    
  default:
    print("Invalid choice. Try again.")
  }
}
