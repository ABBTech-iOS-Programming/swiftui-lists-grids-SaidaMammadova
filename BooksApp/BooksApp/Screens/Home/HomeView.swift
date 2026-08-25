//
//  HomeView.swift
//  BooksApp
//
//  Created by Saida Mammadova on 14.08.26.
//

import SwiftUI

struct HomeView: View {

    @State private var selectedBook: Book?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                offersSection

                SectionHeaderView(title: "Top Of Week", value: Route.books)
                booksSection

                SectionHeaderView(title: "Best Vendors", value: Route.vendors)
                vendorsSection

                SectionHeaderView(title: "Authors", value: Route.authors)
                authorsSection
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .title) {
                Text("Home")
                    .font(.title3)
                    .fontWeight(.bold)
            }
        }
        .sheet(item: $selectedBook) { book in
            BookDetailView(book: book)
        }
    }

    private var offersSection: some View {
        OffersCarouselView(offers: SpecialOffer.samples)
    }

    private var booksSection: some View {
        horizontalCarousel {
            ForEach(Book.samples) { book in
                Button {
                    selectedBook = book
                } label: {
                    BookCardView(book: book)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var vendorsSection: some View {
        horizontalCarousel {
            ForEach(Vendor.samples) { vendor in
                VendorCardView(vendor: vendor)
            }
        }
    }

    private var authorsSection: some View {
        horizontalCarousel {
            ForEach(Author.samples) { author in
                NavigationLink(value: author) {
                    AuthorCardView(author: author)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func horizontalCarousel<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 16) {
                content()
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
