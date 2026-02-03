//
//  FilmsViewModel.swift
//  GhibliSwiftUi
//
//  Created by Josileudo on 02/02/26.
//

import Foundation
import Combine

enum APIError: LocalizedError {
    case invalideURL
}

class FilmsViewModel: ObservableObject {
    enum State {
        case idle
        case loading
        case loaded([Film])
        case error(String)
    }
    
    @Published var state: State = .idle
    @Published var films: [Film] = []
        
    func fetchFilms() async {
        let url = URL(string:  "https://ghibliapi.vercel.app/films")!
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            
            self.films = try JSONDecoder().decode([Film].self, from: data)
        } catch {
            print(error)
        }
    }
}
