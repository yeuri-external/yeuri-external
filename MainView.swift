import SwiftUI
import UniformTypeIdentifiers

struct MainView: View {
    @State private var selectedGame = "Free Fire"
    @State private var showImporter = false
    @State private var importedFile: URL?
    @State private var showSettings = false

    private let purple = Color(red: 0.56, green: 0.22, blue: 0.92)

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 22) {
                        VStack(spacing: 8) {
                            Text("YEURI")
                                .font(.system(size: 36, weight: .black, design: .rounded))
                                .foregroundStyle(.white)
                            Text("EXTERNAL 1.0")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .tracking(4)
                                .foregroundStyle(purple)
                            Text("Tu panel. Tu estilo.")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                        .padding(.top, 24)

                        HStack(spacing: 12) {
                            gameButton("Free Fire")
                            gameButton("Free Fire MAX")
                        }

                        VStack(alignment: .leading, spacing: 14) {
                            Text("ARCHIVOS")
                                .font(.headline)
                                .foregroundStyle(purple)
                            Button {
                                showImporter = true
                            } label: {
                                Label("Importar archivo", systemImage: "folder.badge.plus")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(PurpleButtonStyle())

                            if let importedFile {
                                HStack {
                                    Image(systemName: "doc")
                                        .foregroundStyle(purple)
                                    Text(importedFile.lastPathComponent)
                                        .lineLimit(1)
                                    Spacer()
                                    Button {
                                        self.importedFile = nil
                                    } label: {
                                        Image(systemName: "trash")
                                            .foregroundStyle(.red)
                                    }
                                }
                                .padding(12)
                                .background(Color.white.opacity(0.06))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                            } else {
                                Text("Todavía no has importado ningún archivo.")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                            }
                        }
                        .padding(18)
                        .background(Color.white.opacity(0.045))
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                        .overlay(RoundedRectangle(cornerRadius: 18).stroke(purple.opacity(0.35)))

                        VStack(alignment: .leading, spacing: 12) {
                            Text("BIBLIOTECA DE PARCHES")
                                .font(.headline)
                                .foregroundStyle(purple)
                            Text("Aquí puedes organizar tus recursos y archivos. Esta versión inicial no modifica Free Fire ni aplica parches al juego.")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(18)
                        .background(Color.white.opacity(0.045))
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                        .overlay(RoundedRectangle(cornerRadius: 18).stroke(purple.opacity(0.35)))

                        Button {
                            showSettings = true
                        } label: {
                            Label("Ajustes", systemImage: "gearshape.fill")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(PurpleButtonStyle())
                    }
                    .padding(.horizontal, 18)
                    .padding(.bottom, 30)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .fileImporter(isPresented: $showImporter, allowedContentTypes: [.item], allowsMultipleSelection: false) { result in
                if case .success(let urls) = result {
                    importedFile = urls.first
                }
            }
            .sheet(isPresented: $showSettings) {
                SettingsView()
                    .preferredColorScheme(.dark)
            }
        }
    }

    private func gameButton(_ title: String) -> some View {
        Button {
            selectedGame = title
        } label: {
            Text(title)
                .font(.subheadline.bold())
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(selectedGame == title ? purple : Color.white.opacity(0.08))
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            Form {
                Section("YEURI EXTERNAL") {
                    LabeledContent("Versión", value: "1.0")
                    LabeledContent("Tema", value: "Negro y morado")
                }
                Section("Aviso") {
                    Text("Esta app sirve como panel de organización de archivos y recursos. No incluye inyección, trampas ni evasión de anti-cheat.")
                }
            }
            .navigationTitle("Ajustes")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Cerrar") { }
                }
            }
        }
    }
}

struct PurpleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.bold())
            .padding(.vertical, 14)
            .background(Color(red: 0.48, green: 0.16, blue: 0.82).opacity(configuration.isPressed ? 0.65 : 1))
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
