//
//  ResultCard.swift
//  Patungan
//
//  Created by Raissa Raffi Darmawan on 25/12/26.
//

import SwiftUI

struct ResultCard: View {
    @Binding var result: Int
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Each Person Pays")
                .font(.headline)
                .bold()
            Spacer()
            Text("Rp\(result)")
                .font(.title)
                .bold()
        }
        .foregroundStyle(.primary)
        .padding()
        .frame(maxWidth: .infinity, minHeight: 80)
    }
}

#Preview {
    ResultCard(result: .constant(0))
}
