//
//  RatingStarsView.swift
//  BooksApp
//
//  Created by Saida Mammadova on 25.08.26.
//

import SwiftUI

struct RatingStarsView: View {

    let rating: Int
    var total: Int = 5
    var spacing: CGFloat = 2
    var showsValue: Bool = false

    var body: some View {
        HStack(spacing: spacing) {
            ForEach(0..<total, id: \.self) { index in
                Image(systemName: "star.fill")
                    .foregroundStyle(index < rating ? .yellow : .black)
            }

            if showsValue {
                Text("(\(rating).0)")
            }
        }
    }
}

#Preview {
    VStack(alignment: .leading) {
        RatingStarsView(rating: 4)
        RatingStarsView(rating: 4, showsValue: true)
    }
}
