//
//  ContentView.swift
//  WeSplit
//
//  Created by Davi Muza on 22/01/26.
//

import SwiftUI

struct ContentView: View {
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 2
    @State private var tipPercentage = 20
    @FocusState private var amountisFocused: Bool
    
    let tipPercentages = [10, 15, 20, 25 ,0]
    var totalPerPerson: Double{
        let peopleCount = Double(numberOfPeople + 2)
        let tipSelection = Double(tipPercentage)
        
        let tipValue = checkAmount / 100 * tipSelection
        let grandTotal = checkAmount + tipValue
        let amountPerPerson = grandTotal / peopleCount
        return amountPerPerson
       
    }
    
    var finalCheck: Double{
     let tipToDoubleSelection = Double(tipPercentage)
     let tipToDouble = checkAmount / 100 * tipToDoubleSelection
     let totalCheck = checkAmount + tipToDouble
        return totalCheck
    }
    var body: some View {
        NavigationStack{
            Form{
                Section{
                    TextField("Amount", value: $checkAmount, format: . currency(code: Locale.current.currency?.identifier ?? "USD"))                       .keyboardType(.decimalPad)
                        .focused($amountisFocused)
                    Picker("Number of People", selection: $numberOfPeople){
                        ForEach(2..<20){
                            Text("\($0) People")
                        }
                    }
                }
                Section("How much do you want to tip?"){
                    Picker("Tip Percentage", selection: $tipPercentage){
                        /*ForEach(tipPercentages, id: \.self){
                            Text($0, format: .percent)
                        } this one in comment uses an array called tipPercentages that has only some tips options*/
                        ForEach(0..<101){
                            Text($0, format: .percent)
                        }
                    }
                    .pickerStyle(.navigationLink)
                }
                Section("Amount per person"){
                    Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
                Section("FInal value of the check"){
                    Text(finalCheck, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
            }
            .navigationTitle("WeSplit")
            .toolbar{
                if amountisFocused{
                    Button("Done"){
                        amountisFocused = false
                    }
                    
                }
            }
        }
    }
}
#Preview {
    ContentView()
}



