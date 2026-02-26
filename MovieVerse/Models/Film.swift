//
//  Film.swift
//  MovieVerse
//
//  Created by Pallav Rai on 20/01/26.
//

import Foundation

/// Represents a Studio Ghibli film returned by the API.
struct Film: Codable, Identifiable, Equatable {
    // Core identifiers
    let id: String
    let title: String
    
    // Details
    let description: String
    let director: String
    let producer: String

    // Dates and scores are provided as strings by the API
    let releaseDate: String
    let duration: String
    let score: String
    
    let people: [String]

    enum CodingKeys: String, CodingKey {
        case id,title,description,director,producer,people
        case releaseDate = "release_date"
        case duration = "running_time"
        case score = "rt_score"
    }
}

import Playgrounds

#Playground {
    let url = URL(string: "https://ghibliapi.vercel.app/films")!
    do{
        let (data,_) = try await URLSession.shared.data(from: url)
        let films = try JSONDecoder().decode([Film].self, from: data)
        print(films)
    }catch {
        print(error)
    }
}
