//
//  ContentView.swift
//  MovieVerse
//
//  Created by Pallav Rai on 20/01/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var filmViewModel: FilmViewModel = FilmViewModel()
    
    var body: some View {
        VStack {
            List(filmViewModel.films){
                Text($0.title)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
