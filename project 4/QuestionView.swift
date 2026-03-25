//
//  QuestionView.swift
//  project 4
//
//  Created by Kyle Bublic on 3/29/26.
//

import SwiftUI

struct QuestionView: View {
    let question: Question
    @State private var result = ""

    var body: some View {
        VStack(spacing: 20) {
            Text(question.question)
                .font(.title)
            
            Button {
                result = question.answer == "A" ? "You really Aced that one!" : "Wrong!"
            } label: {
                Text("A: \(question.A.capitalized)") // the answer choices being in lowercase was tweaking me out
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(15)
                    .foregroundColor(.white)
            }
            Button {
               
                    result = question.answer == "B" ? "Hey, not Bad!" : "Wrong!"
                }
            label: {
                Text("B: \(question.B.capitalized)")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.purple)
                    .cornerRadius(15)
                    .foregroundColor(.white)
            }
            Button{
                
                    result = question.answer == "C" ? "You're Correct!" : "Wrong!"
                }
            label: {
                Text("C: \(question.C.capitalized)")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(15)
                    .foregroundColor(.white)
            }
            Button{
                
                    result = question.answer == "D" ? "Don't worry - you got it right!" : "Wrong!"
                }
            label: {
                Text("D: \(question.D.capitalized)")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(15)
                    .foregroundColor(.white)
            }
            Text(result)
        }
        .padding()
        .navigationTitle("Question")
    }
}
