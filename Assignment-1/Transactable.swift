//
//  Transactable.swift
//  Assignment-1
//
//  Created by Mannatpreet Singh Khurana on 2025-09-17.
//
import Foundation

protocol Transactable {
    func deposit(amount: Double, fromPerson: UUID?) -> Bool
    func withdraw(amount: Double, transactionCategory: TransactionCategory?) -> Bool
}
