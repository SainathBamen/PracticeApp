//
//  MultipleDataPassingView1.swift
//  PracticeApp
//
//  Created by Sainath bamen on 06/08/25.
//

import SwiftUI

// MARK: - Model
struct Pokemon: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let type: String
    let power: Int
    let height: Double
    let fights: Int
}

// MARK: - ViewModel
class PokemonViewModel: ObservableObject {
    @Published var pokemons: [Pokemon] = [
        Pokemon(name: "Pikachu", imageName: "pikachu", type: "Electric", power: 90, height: 0.4, fights: 50),
        Pokemon(name: "Charmander", imageName: "blastoise", type: "Fire", power: 80, height: 0.6, fights: 45),
        Pokemon(name: "Bulbasaur", imageName: "gangar", type: "Grass", power: 85, height: 0.7, fights: 40),
        Pokemon(name: "Squirtle", imageName: "squirtle", type: "Water", power: 78, height: 0.5, fights: 38)
    ]
}

// MARK: - Grid View
import SwiftUI

struct PokemonGridView: View {
    @StateObject private var viewModel = PokemonViewModel()
    let columns = [GridItem(.flexible()), GridItem(.flexible())]

    @State private var animate = false

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(viewModel.pokemons.indices, id: \.self) { index in
                        let pokemon = viewModel.pokemons[index]

                        NavigationLink(
                            destination: PokemonDetailView(
                                viewModel: viewModel,
                                pokemonIndex: index
                            )
                        ) {
                            Image(pokemon.imageName)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 150)
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                                .shadow(radius: 5)
                                .scaleEffect(animate ? 1 : 0.6)
                                .opacity(animate ? 1 : 0)
                                .animation(.easeOut.delay(Double(index) * 0.2), value: animate)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Pokémon Grid")
            .onAppear {
                animate = true
            }
        }
    }
}

#Preview {
    PokemonGridView()
}
