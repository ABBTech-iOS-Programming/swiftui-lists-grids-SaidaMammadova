//
//  MainView.swift
//  BooksApp
//
//  Created by Saida Mammadova on 13.08.26.
//

import SwiftUI

enum Route: Hashable {
    case authors
    case vendors
    case books
}

struct MainView: View {
    var body: some View {
        NavigationStack {
            HomeView()
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .authors: AuthorsView()
                    case .vendors: VendorsView()
                    case .books: BooksView()
                    }
                }
                .navigationDestination(for: Author.self) { author in
                    AuthorDetailView(author: author)
                }
        }
    }
}

#Preview {
    MainView()
}
