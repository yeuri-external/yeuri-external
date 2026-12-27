import SwiftUI
import UniformTypeIdentifiers
struct MainView: View {
    @State private var selectedTab = 0
    @State private var selectedGame = "Free Fire"
    @State private var importedFiles: [URL] = []
    @State private var showImporter = false

    private let purple = Color(red: 0.55, green: 0.20, blue: 0.95)

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 0) {
                header

                Picker("Juego", selection: $selectedGame) {
                    Text("Free Fire").tag("Free Fire")
                    Text("Free Fire MAX").tag("Free Fire MAX")
                }
                .pickerStyle(.segmented)
                .padding()

                Group {
                    if selectedTab == 0 {
                        homeView
                    } else if selectedTab == 1 {
                        filesView
                    } else {
                        settingsView
                    }
                }

                Spacer(minLength: 10)

                HStack {
                    tabButton("Inicio", icon: "house.fill", tab: 0)
                    tabButton("Archivos", icon: "folder.fill", tab: 1)
                    tabButton("Ajustes", icon: "gearshape.fill", tab: 2)
                }
                .padding()
                .background(Color.black)
            }
        }
        .preferredColorScheme(.dark)
        .fileImporter(
            isPresented: $showImporter,
            allowedContentTypes: [.item],
            allowsMultipleSelection: true
        ) { result in
            if case .success(let urls) = result {
                importedFiles.append(contentsOf: urls)
            }
        }
    }

    private var header: some View {
        VStack(spacing: 8) {
            Text("YEURI")
                .font(.system(size: 34, weight: .black))
                .foregroundColor(purple)

            Text("EXTERNAL 1.0")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)

            Text("PERSONAL RESOURCE CENTER")
                .font(.system(size: 10))
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 25)
    }

    private var homeView: some View {
        VStack(spacing: 18) {
            panel("Panel principal", subtitle: "Bienvenido a Yeuri External")

            panel("Juego seleccionado", subtitle: selectedGame)

            panel(
                "Biblioteca",
                subtitle: "Organiza tus recursos y archivos"
            )

            Text("Versión 1.0")
                .foregroundColor(.gray)
                .font(.footnote)
        }
        .padding()
    }

    private var filesView: some View {
        VStack(spacing: 15) {
            Button {
                showImporter = true
            } label: {
                Label("Importar archivos", systemImage: "plus")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(purple)
                    .cornerRadius(12)
            }

            if importedFiles.isEmpty {
                Text("No hay archivos importados")
                    .foregroundColor(.gray)
                    .padding()
            } else {
                List(importedFiles, id: \.self) { file in
                    Text(file.lastPathComponent)
                        .foregroundColor(.white)
                        .listRowBackground(Color.black)
                }
                .scrollContentBackground(.hidden)
            }
        }
        .padding()
    }

    private var settingsView: some View {
        VStack(spacing: 15) {
            panel("Personalización", subtitle: "YEURI EXTERNAL 1.0")
            panel("Tema", subtitle: "Negro y morado")
            panel("Estado", subtitle: "Interfaz local")
            panel("Información", subtitle: "Versión 1.0")
        }
        .padding()
    }

    private func panel(_ title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(purple)

            Text(subtitle)
                .foregroundColor(.white)
                .font(.subheadline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(red: 0.10, green: 0.08, blue: 0.14))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(purple.opacity(0.5), lineWidth: 1)
        )
        .cornerRadius(12)
    }

    private func tabButton(
        _ title: String,
        icon: String,
        tab: Int
    ) -> some View {
        Button {
            selectedTab = tab
        } label: {
            VStack(spacing: 5) {
                Image(systemName: icon)
                Text(title)
                    .font(.caption)
            }
            .foregroundColor(selectedTab == tab ? purple : .gray)
            .frame(maxWidth: .infinity)
        }
    }
}
