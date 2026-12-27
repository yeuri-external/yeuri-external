import Foundation
import SwiftUI
import UniformTypeIdentifiers

struct PatchFile: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var name: String
    var storedName: String
    var size: Int64
    var importedAt: Date = .now
}

@MainActor
final class PatchLibrary: ObservableObject {
    @Published private(set) var files: [PatchFile] = []
    @Published var message: String?

    private let folder: URL
    private let indexURL: URL

    init() {
        let root = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        folder = root.appendingPathComponent("YeuriPatchLibrary", isDirectory: true)
        indexURL = folder.appendingPathComponent("library.json")
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        load()
    }

    func importURLs(_ urls: [URL]) {
        var added = 0
        for url in urls {
            let granted = url.startAccessingSecurityScopedResource()
            defer { if granted { url.stopAccessingSecurityScopedResource() } }
            do {
                let destinationName = UUID().uuidString + "_" + url.lastPathComponent
                let destination = folder.appendingPathComponent(destinationName)
                try FileManager.default.copyItem(at: url, to: destination)
                let values = try destination.resourceValues(forKeys: [.fileSizeKey])
                files.insert(PatchFile(name: url.lastPathComponent, storedName: destinationName,
                                       size: Int64(values.fileSize ?? 0)), at: 0)
                added += 1
            } catch {
                message = "No se pudo importar \(url.lastPathComponent): \(error.localizedDescription)"
            }
        }
        save()
        if added > 0 { message = "Se importaron \(added) archivo(s)." }
    }

    func delete(_ item: PatchFile) {
        try? FileManager.default.removeItem(at: folder.appendingPathComponent(item.storedName))
        files.removeAll { $0.id == item.id }
        save()
    }

    func fileURL(for item: PatchFile) -> URL {
        folder.appendingPathComponent(item.storedName)
    }

    private func load() {
        guard let data = try? Data(contentsOf: indexURL),
              let decoded = try? JSONDecoder().decode([PatchFile].self, from: data) else { return }
        files = decoded
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(files) else { return }
        try? data.write(to: indexURL, options: .atomic)
    }
}
