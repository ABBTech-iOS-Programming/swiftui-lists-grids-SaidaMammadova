//
//  SectionHeaderView.swift
//  BooksApp
//
//  Created by Saida Mammadova on 14.08.26.
//

import SwiftUI

struct SectionHeaderView<Value: Hashable>: View {
    let title: String
    let value: Value

    var body: some View {
        HStack {
            Text(title)
                .font(.title3)
                .fontWeight(.bold)

            Spacer()

            NavigationLink(value: value) {
                Text("See all")
                    .font(.headline)
                    .foregroundStyle(Color.appPurple)
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    NavigationStack {
        SectionHeaderView(title: "Top of Week", value: Route.books)
    }
}
