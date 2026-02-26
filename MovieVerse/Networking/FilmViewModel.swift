//
//  FilmViewModel.swift
//  MovieVerse
//
//  Created by Pallav Rai on 20/01/26.
//
import Foundation
import Observation

enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case decoding(Error)
    case networkError(Error)
    
    var errorDescription: String?{
        switch self {
        case .invalidURL: return "Invalid URL"
        case .invalidResponse: return "Invalid Response"
        case .decoding(let e): return "Decoding Error: \(e)"
        case .networkError(let e): return "Network Error: \(e)"
        }
    }
}

@Observable
class FilmViewModel {
    
    enum State: Equatable {
        case idle
        case loading
        case loaded([Film])
        case error(String)
    }
    
    var state: State = .idle
    var films : [Film] = []
    
    func fetch() async {
        
        guard state == .idle else { return }
        state = .loading
        do {
            let films = try await fetchFilms()
            self.state = .loaded(films)
        } catch let error as APIError{
            self.state = .error(error.errorDescription ?? "Unknown Error")
        } catch {
            self.state = .error("Unknown Error")
        }
    }
    
    private func fetchFilms() async throws -> [Film]{
        state = .loading
        guard let url = URL(string: "https://ghibliapi.vercel.app/films") else {
            state = .error(APIError.invalidURL.localizedDescription)
            throw APIError.invalidURL
        }
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let httprResponse = response as? HTTPURLResponse,(200...299).contains(httprResponse.statusCode) else {
                throw APIError.invalidResponse
            }
            let decoded = try JSONDecoder().decode([Film].self, from: data)
            return decoded
        } catch let error as DecodingError{
            throw APIError.decoding(error)
        } catch let error as URLError{
            throw APIError.networkError(error)
        }
    }
}
