//
//  FilmListView.swift
//  MovieVerse
//
//  Created by Pallav Rai on 26/02/26.
//

import SwiftUI

struct FilmListView: View {
    @State private var filmsViewModel = FilmViewModel()
    var body: some View {
        NavigationStack{
            switch filmsViewModel.state {
                case .idle:
                    Text("No films yet")
                    
                case .loading:
                    Text("Loading....")
                case .loaded(let films):
                    List(films){
                        Text($0.title)
                    }
                case .error(let error):
                    Text(error).foregroundStyle(.pink)
            }
        }.task{
            await filmsViewModel.fetch()
        }
       
    }
}

#Preview {
    FilmListView()
}
