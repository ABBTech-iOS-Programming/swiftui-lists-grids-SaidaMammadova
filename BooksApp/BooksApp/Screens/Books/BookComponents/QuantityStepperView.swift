//
//  QuantityStepperView.swift
//  BooksApp
//
//  Created by Saida Mammadova on 20.08.26.
//

import SwiftUI

struct QuantityStepperView: View {

    @Binding var quantity: Int

    var body: some View {
        HStack(spacing: 16) {
            Button {
                if quantity > 0 {
                    quantity -= 1
                }
            } label: {
                Image(systemName: "minus")
            }
            .foregroundStyle(Color.appPurple.opacity(0.5))
            .bold()

            Text("\(quantity)")
                .font(.title3)
                .bold()
                .frame(minWidth: 24)

            Button {
                quantity += 1
            } label: {
                Image(systemName: "plus")
            }
            .foregroundStyle(.white)
            .bold()
            .padding(5)
            .background(Color.appPurple)
            .clipShape(.circle)
            
        }
        .font(.subheadline)
        .foregroundStyle(Color.appPurple)
        .padding(12)
        .background(Color.appPurple.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        
    }
}

#Preview {
    QuantityStepperView(quantity: .constant(1))
        .padding()
}
