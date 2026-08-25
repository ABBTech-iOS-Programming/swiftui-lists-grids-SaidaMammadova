//
//  BookDetailView.swift
//  BooksApp
//
//  Created by Saida Mammadova on 20.08.26.
//

import SwiftUI

struct BookDetailView: View {

    let book: Book

    @Environment(\.dismiss) private var dismiss

    @State private var isFavorite = false
    @State private var quantity = 1

    private var totalPrice: Double {
        book.price * Double(quantity)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                bookCover
                titleRow
                reviewSection
                quantityRow
                actionButtons
            }
            .padding()
        }
        .presentationDetents([.large])
        .presentationDragIndicator(.visible)
    }

    private var bookCover: some View {
        Image(book.imageName)
            .resizable()
            .scaledToFill()
            .frame(width: 240, height: 320)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .background(Color(.appGray))
            .padding()
            .frame(maxWidth: .infinity)
    }

    private var titleRow: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 16) {
                Text(book.title)
                    .font(.title2)
                    .fontWeight(.bold)

                Image("gooday")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 26)

                Text(book.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            favoriteButton
        }
    }

    private var favoriteButton: some View {
        Button {
            isFavorite.toggle()
        } label: {
            Image(systemName: isFavorite ? "heart.fill" : "heart")
                .font(.title3)
                .foregroundStyle(Color.appPurple)
        }
    }

    private var reviewSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Review")
                .font(.title3)
                .bold()

            RatingStarsView(rating: 4, showsValue: true)
        }
    }

    private var quantityRow: some View {
        HStack(spacing: 20) {
            QuantityStepperView(quantity: $quantity)

            Text("$\(totalPrice, specifier: "%.2f")")
                .font(.title3)
                .bold()
                .foregroundStyle(.appPurple)

            Spacer()
        }
    }

    private var actionButtons: some View {
        HStack(spacing: 16) {
            Button {
                dismiss()
            } label: {
                Text("Continue shopping")
                    .font(.title3)
                    .bold()
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.appPurple)
                    .clipShape(RoundedRectangle(cornerRadius: 48))
            }

            Button {
                // cart irelide
            } label: {
                Text("View cart")
                    .font(.title3)
                    .bold()
                    .foregroundStyle(Color.appPurple)
                    .padding()
                    .background(Color.appPurple.opacity(0.05))
                    .clipShape(RoundedRectangle(cornerRadius: 48))
            }
        }
    }

}

#Preview {
    NavigationStack {
        BookDetailView(book: Book.samples[0])
    }
}
