import Foundation

struct PatchLibraryItem: Identifiable {
    let id = UUID()
    let name: String
    let description: String
}

enum PatchLibrary {
    static let items: [PatchLibraryItem] = [
        PatchLibraryItem(name: "Recurso personalizado", description: "Elemento de ejemplo para la biblioteca.")
    ]
}
