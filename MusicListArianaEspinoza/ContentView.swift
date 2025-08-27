//
//  ContentView.swift
//  MusicListArianaEspinoza
//
//  Created by Alumno on 18/08/25.
//

// Todo el proyecto cumple con las reglas de Clean Code de small views ya que se separó cada sección en views más pequeñas para evitar sobrecargar las vistas y que tengan más de un propósito definido como en single responsability
import SwiftUI


struct ContentView: View {
    
    var body: some View {
        
        TabView {
            
            ArtistBiographyView()
                .tabItem {
                    Label("Artist", systemImage: "person.fill")
                }
            
            AlbumsTabView()
                .tabItem {
                    Label("Albums", systemImage: "music.note.list")
            }
        }
        
        
    }
}

#Preview {
    ContentView()
}
