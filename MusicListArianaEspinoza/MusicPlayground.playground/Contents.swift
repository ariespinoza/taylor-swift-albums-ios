import UIKit


import SwiftUI

var arrPlaces = [Album]()



func loadPlaces() async throws -> [Album] {
    let url = URL(string: "https://tec-actions-test-production.up.railway.app/places")
    let(data, _) = try await URLSession.shared.data(from: url!)
    let albums = try JSONDecoder().decode([Album].self, from: data)
    return albums
}

    arrPlaces = try await loadPlaces()
    arrPlaces.forEach { album in
        print(album.name)
    }

