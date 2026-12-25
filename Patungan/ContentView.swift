import SwiftUI
import Playgrounds

struct ContentView: View {
    @State var amount: Int = 0
    @State var people: Int = 0
    @State var selectedServiceCharge: Double = 0
    @State var selectedTaxRates: Double = 0
    
    let maxPeople: Int = 100
    let serviceCharges: [Double] = [0, 5, 7.5, 10]
    let taxRates: [Double] = [0, 10, 11]
    
    var body: some View {
        VStack(spacing: 16) {
            Form {
                Section {
                    Text("Amount")
                    TextField("Amount", value: $amount, format: .currency(code: "IDR"))
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                }
                Section {
                    Stepper("Number of People (\(people))", value: $people, in: 0...maxPeople)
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
            }
            .scrollContentBackground(.hidden)
            
            VStack(spacing: 24) {
                Button("Calculate") {
                    
                }
                .font(.headline)
                .buttonStyle(.borderedProminent)
                
                HStack {
                    Text("RESULT")
                        .font(.title)
                        .bold()
                    Spacer()
                    Text("0")
                        .font(.largeTitle)
                        .bold()
                }
                .foregroundStyle(.white)
                .padding()
                .frame(maxWidth: .infinity, minHeight: 80)
                .background {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.black.opacity(0.3))
                }
                .padding(.horizontal)
            }
        }
        .padding()
    }
    
    func convertToPercentages(_ num: Double) -> String {
        String(num * 100 / 100)
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
