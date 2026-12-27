import SwiftUI
import UIKit
import UniformTypeIdentifiers

private enum YeuriTheme {
    static let purple = Color(red: 0.62, green: 0.28, blue: 0.98)
    static let gold = Color(red: 0.98, green: 0.68, blue: 0.12)
    static let background = Color.black
    static let panel = Color(red: 0.105, green: 0.105, blue: 0.12)
    static let muted = Color.white.opacity(0.58)
}

private struct PatchOption: Identifiable {
    let id: String
    let title: String
    let subtitle: String
}

struct MainView: View {
    @StateObject private var library = PatchLibrary()
    @AppStorage("yeuri.selectedGame") private var selectedGame = "FF Normal"
    @AppStorage("yeuri.localAccountLabel") private var accountLabel = "ONFIRE IOS"
    @State private var selectedTab = 0
    @State private var showImporter = false
    @State private var localSelections: Set<String> = []
    @State private var showResetAlert = false

    private let options: [PatchOption] = [
        .init(id: "aim-drag", title: "AIM DRAG", subtitle: "FREE FIRE"),
        .init(id: "aimbody", title: "AIMBODY", subtitle: "FREE FIRE"),
        .init(id: "aim-drag-antenna", title: "AIM DRAG + ANTENA", subtitle: "FREE FIRE"),
        .init(id: "aim-neck", title: "AIM NECK", subtitle: "FREE FIRE"),
        .init(id: "neck-antenna", title: "NECK ANTENA", subtitle: "FREE FIRE"),
        .init(id: "body-antenna", title: "BODY ANTENA", subtitle: "FREE FIRE")
    ]

    var body: some View {
        ZStack {
            YeuriTheme.background.ignoresSafeArea()
            TabView(selection: $selectedTab) {
                gamePanel(game: "FF Normal").tabItem { Label("FF Normal", systemImage: "scope") }.tag(0)
                gamePanel(game: "FF Max").tabItem { Label("FF Max", systemImage: "scope") }.tag(1)
                accountPanel.tabItem { Label("Account", systemImage: "person.crop.circle") }.tag(2)
                libraryPanel.tabItem { Label("Archivos", systemImage: "folder") }.tag(3)
            }
            .tint(YeuriTheme.gold)
        }
        .preferredColorScheme(.dark)
        .alert("YEURI EXTERNAL", isPresented: Binding(get: { library.message != nil }, set: { if !$0 { library.message = nil } })) {
            Button("Aceptar", role: .cancel) { library.message = nil }
        } message: { Text(library.message ?? "") }
        .alert("Quitar activación local", isPresented: $showResetAlert) {
            Button("Cancelar", role: .cancel) { }
            Button("Quitar", role: .destructive) { localSelections.removeAll() }
        } message: { Text("Esto solo restablece las selecciones visuales guardadas en este dispositivo. No cambia el juego ni una cuenta externa.") }
    }

    private func gamePanel(game: String) -> some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 15) {
                    Text(game).font(.system(size: 29, weight: .bold)).foregroundStyle(.white).padding(.top, 14)
                    Text(game).font(.headline).foregroundStyle(.white)
                        .frame(maxWidth: .infinity, alignment: .leading).padding(15)
                        .background(YeuriTheme.panel, in: RoundedRectangle(cornerRadius: 13))
                    sectionLabel("PATCH CONTROL")
                    ForEach(options) { option in
                        patchRow(option, game: game)
                    }
                    HStack(spacing: 7) {
                        Circle().fill(YeuriTheme.gold).frame(width: 6, height: 6)
                        Text(localSelections.isEmpty ? "READY — SELECT A ROW" : "\(localSelections.count) SELECCIÓN(ES) LOCAL(ES)")
                            .font(.system(size: 10, weight: .semibold)).foregroundStyle(YeuriTheme.gold)
                    }.padding(.top, 3)
                    Text("Los interruptores solo guardan una selección visual dentro de YEURI EXTERNAL. No aplican parches ni modifican Free Fire.")
                        .font(.caption2).foregroundStyle(YeuriTheme.muted).padding(.top, 2)
                }.padding(.horizontal, 15).padding(.bottom, 22)
            }
            .background(Color.black)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("YEURI EXTERNAL").font(.caption.weight(.bold)).tracking(1.1).foregroundStyle(.white)
                }
            }
        }
        .onAppear { selectedGame = game }
    }

    private func patchRow(_ option: PatchOption, game: String) -> some View {
        let key = "\(game)-\(option.id)"
        let isOn = localSelections.contains(key)
        return HStack(spacing: 11) {
            Image(systemName: "bolt.fill").font(.system(size: 13)).foregroundStyle(Color.orange)
            VStack(alignment: .leading, spacing: 3) {
                Text(option.title).font(.system(size: 12, weight: .heavy)).foregroundStyle(.white)
                Text("\(option.subtitle) · \(game.uppercased())").font(.system(size: 8, weight: .bold)).foregroundStyle(YeuriTheme.gold)
            }
            Spacer(minLength: 4)
            Text(isOn ? "ON" : "OFF").font(.system(size: 9, weight: .bold)).foregroundStyle(YeuriTheme.gold)
            Toggle(option.title, isOn: Binding(get: { localSelections.contains(key) }, set: { value in
                if value { localSelections.insert(key) } else { localSelections.remove(key) }
            })).labelsHidden().tint(YeuriTheme.purple).scaleEffect(0.82, anchor: .trailing).frame(width: 48)
        }
        .padding(.horizontal, 12).padding(.vertical, 12)
        .background(YeuriTheme.panel, in: RoundedRectangle(cornerRadius: 13))
        .overlay(RoundedRectangle(cornerRadius: 13).stroke(Color.white.opacity(0.07), lineWidth: 1))
    }

    private var accountPanel: some View {
        NavigationStack {
            List {
                Section { 
                    VStack(alignment: .leading, spacing: 11) {
                        sectionLabel("ACCOUNT")
                        LabeledContent("Cuenta", value: accountLabel)
                        LabeledContent("Estado", value: "Not verified")
                    }.listRowBackground(YeuriTheme.panel)
                }
                Section {
                    sectionLabel("LICENSE")
                    LabeledContent("Acceso YEURI", value: "No configurado")
                    LabeledContent("Sistema anterior", value: "No incluido")
                }.listRowBackground(YeuriTheme.panel)
                Section {
                    sectionLabel("VERIFIED VERSIONS")
                    statusLine("Current version", value: "1.0", good: true)
                    statusLine("Device", value: UIDevice.current.model)
                    statusLine("iOS", value: UIDevice.current.systemVersion)
                    statusLine("Backend", value: "Local / sin conectar")
                    statusLine("iOS 16+", value: "Interfaz compatible")
                }.listRowBackground(YeuriTheme.panel)
                Section {
                    Button(role: .destructive) { showResetAlert = true } label: { Text("Remove activation") }
                }.listRowBackground(YeuriTheme.panel)
                Section {
                    Text("La pantalla muestra el estado real de esta instalación. No simula una verificación de servidor ni una licencia activa.")
                        .font(.caption2).foregroundStyle(YeuriTheme.muted)
                }.listRowBackground(Color.clear)
            }
            .scrollContentBackground(.hidden).background(Color.black)
            .navigationTitle("Account")
        }
    }

    private var libraryPanel: some View {
        NavigationStack {
            Group {
                if library.files.isEmpty {
                    ContentUnavailableView("Biblioteca vacía", systemImage: "folder.badge.plus",
                        description: Text("Importa y organiza tus documentos en el dispositivo."))
                } else {
                    List {
                        ForEach(library.files) { item in
                            HStack(spacing: 10) {
                                Image(systemName: "doc.fill").foregroundStyle(YeuriTheme.purple)
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(item.name).lineLimit(1)
                                    Text(ByteCountFormatter.string(fromByteCount: item.size, countStyle: .file)).font(.caption).foregroundStyle(.secondary)
                                }
                                Spacer()
                                ShareLink(item: library.fileURL(for: item)) { Image(systemName: "square.and.arrow.up") }.tint(YeuriTheme.purple)
                            }.listRowBackground(YeuriTheme.panel)
                            .swipeActions { Button(role: .destructive) { library.delete(item) } label: { Label("Eliminar", systemImage: "trash") } }
                        }
                    }.scrollContentBackground(.hidden)
                }
            }
            .background(Color.black).navigationTitle("Archivos")
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button { showImporter = true } label: { Image(systemName: "plus") } } }
            .fileImporter(isPresented: $showImporter, allowedContentTypes: [.item], allowsMultipleSelection: true) { result in
                switch result { case .success(let urls): library.importURLs(urls); case .failure(let error): library.message = error.localizedDescription }
            }
        }
    }

    private func sectionLabel(_ value: String) -> some View {
        Text(value).font(.system(size: 9, weight: .bold)).tracking(1.2).foregroundStyle(YeuriTheme.gold)
    }

    private func statusLine(_ title: String, value: String, good: Bool = false) -> some View {
        LabeledContent(title) { Text(value).foregroundStyle(good ? .green : YeuriTheme.muted) }
    }
}
