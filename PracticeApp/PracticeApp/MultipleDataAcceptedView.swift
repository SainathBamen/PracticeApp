//
//  MultipleDataAcceptedView.swift
//  PracticeApp
//
//  Created by Sainath bamen on 06/08/25.
//

//import SwiftUI
//
//
//struct PokemonDetailView: View {
//    @ObservedObject var viewModel: PokemonViewModel
//
//    var body: some View {
//        VStack(spacing: 20) {
//            Image(viewModel.pokemon.imageName)
//                .resizable()
//                .scaledToFit()
//                .frame(height: 200)
//                .clipShape(RoundedRectangle(cornerRadius: 20))
//                .shadow(radius: 10)
//
//            Text(viewModel.pokemon.name)
//                .font(.largeTitle)
//                .bold()
//
//            Text("Type: \(viewModel.pokemon.type)")
//            Text("Power: \(viewModel.pokemon.power)")
//            Text("Height: \(viewModel.pokemon.height, specifier: "%.1f") m")
//            Text("Fights: \(viewModel.pokemon.fights)")
//        }
//        .padding()
//        .navigationTitle(viewModel.pokemon.name)
//    }
//}
//

import SwiftUI

struct PokemonDetailView: View {
    @ObservedObject var viewModel: PokemonViewModel
    let pokemonIndex: Int

    var body: some View {
        let pokemon = viewModel.pokemons[pokemonIndex]

        VStack(spacing: 20) {
            Image(pokemon.imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .shadow(radius: 10)

            Text(pokemon.name)
                .font(.largeTitle)
                .fontWeight(.bold)

            VStack(alignment: .leading, spacing: 10) {
                Text("Type: \(pokemon.type)")
                Text("Power: \(pokemon.power)")
                Text("Height: \(pokemon.height, specifier: "%.1f") m")
                Text("Fights: \(pokemon.fights)")
            }
            .font(.title3)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()

            Button("Add Fight") {
                viewModel.pokemons[pokemonIndex] = Pokemon(
                    name: pokemon.name,
                    imageName: pokemon.imageName,
                    type: pokemon.type,
                    power: pokemon.power,
                    height: pokemon.height,
                    fights: pokemon.fights + 1
                )
            }
            .padding()
            .background(.blue)
            .foregroundColor(.white)
            .clipShape(Capsule())

            Spacer()
        }
        .padding()
        .navigationTitle(pokemon.name)
    }
}
