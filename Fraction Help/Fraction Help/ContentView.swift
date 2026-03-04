import SwiftUI

struct ContentView: View {
    
    @State private var fractionInput = ""
    @State private var submittedFraction = ""
    
    var body: some View {
        ZStack {
            
            ARViewContainer(fraction: $submittedFraction)
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                Spacer()
                
                VStack(spacing: 12) {
                    
                    TextField("Enter fraction (e.g. 2/3)", text: $fractionInput)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.numbersAndPunctuation)
                    
                    Button("Show Fraction") {
                        submittedFraction = fractionInput
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(16)
                .padding()
            }
        }
    }
}
