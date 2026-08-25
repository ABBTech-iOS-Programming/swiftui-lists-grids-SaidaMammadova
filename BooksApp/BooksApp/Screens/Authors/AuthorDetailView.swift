//
//  AuthorDetailView.swift
//  BooksApp
//
//  Created by Saida Mammadova on 20.08.26.
//

import SwiftUI

struct AuthorDetailView: View {

    let author: Author

    @State private var selectedBook: Book?

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                header
                aboutSection
                productsSection
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .title) {
                Text("Authors")
                    .font(.title2)
                    .fontWeight(.bold)
            }
        }
        .sheet(item: $selectedBook) { book in
            BookDetailView(book: book)
        }
    }

    private var header: some View {
        VStack(spacing: 16) {
            Image(author.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 120, height: 120)
                .clipShape(Circle())

            Text(author.category)

            Text(author.name)
                .font(.title2)
                .fontWeight(.bold)

            RatingStarsView(rating: 4, showsValue: true)
                .font(.title2)
        }
        .frame(maxWidth: .infinity)
    }

    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("About")
                .font(.title3)
                .bold()

            Text(author.description)
                .foregroundStyle(.appDeepGray)
        }
    }

    private var productsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Products")
                .font(.title3)
                .bold()

            LazyVGrid(columns: columns, spacing: 24) {
                ForEach(Book.samples) { book in
                    Button {
                        selectedBook = book
                    } label: {
                        BookCardView(book: book, width: 170, imageHeight: 170)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

}

#Preview {
    NavigationStack {
        AuthorDetailView(author: Author.samples[0])
    }
}
