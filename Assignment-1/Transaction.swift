//
//  Transaction.swift
//  Assignment-1
//
//  Created by Mannatpreet Singh Khurana on 2025-09-17.
//

import Foundation

enum TransactionCategory: String {
    case food
    case rent
    case subscriptions
    case travel
    case other
}

enum TransactionType: String {
    case income
    case expense
}

struct Transaction {
    var id: UUID
    var amount : Double
    var date : Date
    var transactionCategory: TransactionCategory?
    var transactionType: TransactionType
    var fromPerson: UUID?
    var toPerson: UUID?
    
    init(id: UUID, amount: Double, date: Date, transactionCategory: TransactionCategory? = nil, transactionType: TransactionType, fromPerson: UUID? = nil, toPerson: UUID? = nil) {
        self.id = UUID()
        self.amount = amount
        self.date = Date()
        self.transactionCategory = transactionCategory
        self.transactionType = transactionType
        self.fromPerson = fromPerson
        self.toPerson = toPerson
    }
}

