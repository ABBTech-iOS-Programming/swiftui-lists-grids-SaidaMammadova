//
//  Book.swift
//  BooksApp
//
//  Created by Saida Mammadova on 13.08.26.
//

import Foundation

struct Book: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let author: String
    let price: Double
    let imageName: String
    let description: String
}

extension Book {
    static let samples: [Book] = [
    Book(title: "The Kite Runner", author: "Khaled Hosseini", price: 14.99, imageName: "kite_runner",
         description: "A story of friendship and redemption set against the backdrop of Afghanistan's tumultuous history."),
    Book(title: "The Subtle Art", author: "Mark Manson", price: 20.99, imageName: "subtleArt",
         description: "A counterintuitive approach to living a good life, focused on caring about what truly matters."),
    Book(title: "The Art of War", author: "Sun Tzu", price: 14.99, imageName: "art_of_war",
         description: "An ancient Chinese military treatise on strategy, tactics, and the philosophy of conflict."),
    Book(title: "Atomic Habits", author: "James Clear", price: 16.99, imageName: "atomic_habits",
         description: "A practical guide to building good habits and breaking bad ones through small changes."),
    Book(title: "Deep Work", author: "Cal Newport", price: 18.99, imageName: "deep_work",
         description: "A guide to developing focused, distraction-free work habits in a noisy world."),
    Book(title: "1984", author: "George Orwell", price: 12.99, imageName: "book_1984",
         description: "A dystopian novel exploring totalitarianism, surveillance, and the loss of individual freedom."),
    Book(title: "The Alchemist", author: "Paulo Coelho", price: 13.50, imageName: "alchemist",
         description: "A shepherd's journey to discover his personal legend and the meaning of true fulfillment."),
    Book(title: "Sapiens", author: "Yuval Noah Harari", price: 22.00, imageName: "sapiens",
         description: "A sweeping look at the history of humankind, from the Stone Age to the modern era."),
    Book(title: "To Kill a Mockingbird", author: "Harper Lee", price: 11.99, imageName: "mockingbird",
         description: "A powerful story of racial injustice and moral growth in the American South."),
    Book(title: "The Great Gatsby", author: "F. Scott Fitzgerald", price: 10.99, imageName: "gatsby",
         description: "A tragic tale of wealth, love, and the American Dream in the Jazz Age.")
    ]
}
