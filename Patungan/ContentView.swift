import SwiftUI
import Playgrounds

struct ContentView: View {
    @State var amount: Int = 0
    @State var people: Int = 1
    @State var result: Int = 0
    @State var selectedServiceCharge: Double = 0
    @State var selectedTaxRates: Double = 0
    
    let maxPeople: Int = 100
    let serviceCharges: [Double] = [0, 5, 7.5, 10]
    let taxRates: [Double] = [0, 10, 11]
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Patungan")
                .font(.largeTitle)
                .bold()
            
            Form {
                Section {
                    Text("Amount")
                    TextField("Amount", value: $amount, format: .currency(code: "IDR"))
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.bordered)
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
            }
            .scrollContentBackground(.hidden)
            
            VStack(spacing: 24) {
                HStack {
                    Text("Each Person Pays")
                        .font(.headline)
                        .bold()
                    Spacer()
                    Text("Rp\(result)")
                        .font(.title)
                        .bold()
                }
                .foregroundStyle(.background)
                .padding()
                .frame(maxWidth: .infinity, minHeight: 80)
                .background {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.primary)
                }
                .padding(.horizontal)
            }
        }
        .onChange(of: amount) {
            result = calculateBill(amount, people, selectedServiceCharge, selectedTaxRates)
        }
        .onChange(of: people) {
            result = calculateBill(amount, people, selectedServiceCharge, selectedTaxRates)
        }
        .onChange(of: selectedServiceCharge) {
            result = calculateBill(amount, people, selectedServiceCharge, selectedTaxRates)
        }
        .onChange(of: selectedTaxRates) {
            result = calculateBill(amount, people, selectedServiceCharge, selectedTaxRates)
        }
        .padding()
    }
    
    func convertToPercentages(_ num: Double) -> String {
        String(num * 100 / 100)
    }
    
    func calculateBill(_ amount: Int, _ people: Int, _ serviceCharge: Double, _ taxRate: Double) -> Int {
        let serviceChargeBill: Double = Double(amount) + (Double(amount) * serviceCharge / 100)
        let afterTaxBill: Double = serviceChargeBill + (serviceChargeBill * taxRate / 100)
        
        let finalBill: Int = Int(afterTaxBill) / people
        
        return finalBill
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
