//
//  ContentView.swift
//  project 4
//
//  Created by Kyle Bublic on 3/25/26.
//

import SwiftUI

struct Question: Codable, Hashable {
    let question: String
    let A: String
    let B: String
    let C: String
    let D: String
    let answer: String
}

struct ContentView: View {
    // store questions DONE
    @State private var questions: [Question] = []
  
    
    var body: some View {
        NavigationStack {
            List {
                // Add NavigationLink to QuestionView for each question DONE
                ForEach(questions, id: \.self) { q in
                    NavigationLink(destination: QuestionView(question: q)) {
                        Text(q.question)
                            .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.ultraThinMaterial)
                        .cornerRadius(15)
                    }
                }
                
            }
            // Add navigationTitle DONE
            .navigationTitle("Trivia")
            // Add shuffle button in toolbar DONE
            .toolbar {
                Button {
                    questions.shuffle()
                } label: {Image(systemName: "shuffle")}
                
            }
        }
        .onAppear {
            let url: URL = Bundle.main.url(forResource: "questions", withExtension: "json")!
            let data = try! Data(contentsOf: url)
            // decode the questions DONE
            questions = (try? JSONDecoder().decode([Question].self, from: data)) ?? []
        }
    }
    
}

#Preview {
    ContentView()
}
