//
//  FilmListView.swift
//  GhibliSwiftUi
//
//  Created by Josileudo on 02/02/26.
//

import SwiftUI


struct FilmListView: View {
    @StateObject var viewModel: FilmsViewModel = FilmsViewModel()
    
    var body: some View {
        List(viewModel.films) {
            Text($0.title)
        }
        .task {
            await viewModel.fetchFilms()
        }
    }
}

#Preview {
    FilmListView()
        .environmentObject(FilmsViewModel())
}
