//
//  ContentView.swift
//  TipCalculatorApp
//
//  Created by Wiley, Evan on 2/2/26.
//

import SwiftUI

struct ContentView: View {
    @State private var billAmount: Double = 0
    @State private var tipPercentage: Double = 0
    @State private var numberOfPeople: Double = 1
    @State private var showResults: Bool = false
    
    private var tipAmount: Double { billAmount * (tipPercentage / 100)}
    private var totalAmount: Double { billAmount + tipAmount}
    private var amountPerPerson: Double { totalAmount / numberOfPeople}
    
    var body: some View {
        
        VStack(spacing: 16) {
            
            Text("Modern Tip Calculator")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Spacer()
            
            Text("Tip Calculator")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            ZStack{
                Circle()
                    .fill(Color.black)
                    .frame(width: 90, height: 90)
                    .shadow(radius: 7)
                
                Image(systemName: "dollarsign")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(.white)
            }
            .padding(.bottom,6)
            
            VStack(spacing: -5) {
                
                VStack(alignment: .leading){
                    Text("Bill Amount")
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .center)
                        
                    Text("\(billAmount, format: .currency(code: "USD"))")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.purple)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    Slider(value: $billAmount, in: 0...500, step: 1)
                        .tint(.purple)
                        .padding()
                }
                VStack(alignment: .leading){
                    Text("Tip Percentage")
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    Text("\(Int(tipPercentage))%")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.green)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    Slider(value: $tipPercentage, in: 0...30, step: 1)
                        .tint(.green)
                        .padding(.horizontal)
                }
                VStack(alignment: .leading){
                    Text("Amount of People")
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    Text("\(Int(numberOfPeople))")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.orange)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    Slider(value: $numberOfPeople, in: 1...20, step: 1)
                        .tint(.orange)
                        .padding(.horizontal)
                }
            }
            .padding()
            .background(Color(.systemGray4))
            .cornerRadius(40)
            .shadow(radius: 7)
            Button(action: {
                showResults.toggle()
            }) {
                Text(showResults ? "Hide Results" : "calculate")
                    .foregroundColor(.black)
                    .fontWeight(.bold)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(showResults ? Color.red : Color.blue)
            }
            if showResults {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Tip: \(tipAmount, format: .currency(code: "USD"))")
                    Text("Total: \(totalAmount, format: .currency(code: "USD"))")
                    Text("Per Person: \(amountPerPerson,  format: .currency(code: "USD"))")
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white)
                .cornerRadius(12)
                .shadow(radius: 7)
                
            }
            Spacer()
        }
        .padding()
    }
}
#Preview{
    ContentView()
}


