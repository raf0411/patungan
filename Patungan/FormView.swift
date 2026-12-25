//
//  FormView.swift
//  Patungan
//
//  Created by Raissa Raffi Darmawan on 25/12/26.
//

import SwiftUI

struct FormView: View {
    @Binding var amount: Int
    @Binding var people: Int
    @Binding var result: Int
    @Binding var selectedServiceCharge: Double
    @Binding var selectedTaxRates: Double
    
    let maxPeople: Int = 100
    let serviceCharges: [Double] = [0, 5, 7.5, 10]
    let taxRates: [Double] = [0, 10, 11]
    
    var body: some View {
        Form {
            Section {
                Text("Amount")
                TextField("Amount", value: $amount, format: .currency(code: "IDR"))
                    .keyboardType(.decimalPad)
                    .textFieldStyle(.bordered)
                    .submitLabel(.done)
            }
            Section {
                Stepper("Number of People (\(people))", value: $people, in: 1...maxPeople)
            }
            
            Section {
                Picker("Service charge", selection: $selectedServiceCharge) {
                    ForEach(serviceCharges, id: \.self) { num in
                        Text("\(convertToPercentages(num))%")
                    }
                }
                
                Picker("Tax rates", selection: $selectedTaxRates) {
                    ForEach(taxRates, id: \.self) { num in
                        Text("\(convertToPercentages(num))%")
                    }
                }
            }
            
            ResultCard(result: $result)
        }
        .scrollContentBackground(.hidden)
    }
    
    func convertToPercentages(_ num: Double) -> String {
        String(num * 100 / 100)
    }
}

#Preview {
    FormView(amount: .constant(0), people: .constant(0), result: .constant(0), selectedServiceCharge: .constant(0), selectedTaxRates: .constant(0))
}
