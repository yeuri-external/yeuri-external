import Foundation
struct PatchItem: Identifiable, Codable {
    let id: UUID
    var name: String
    var description: String
    var fileName: String
    var isEnabled: Bool

    init(
        name: String,
        description: String,
        fileName: String,
        isEnabled: Bool = false
    ) {
        self.id = UUID()
        self.name = name
        self.description = description
        self.fileName = fileName
        self.isEnabled = isEnabled
    }
}

final class PatchLibrary: ObservableObject {
    @Published var items: [PatchItem] = [
        PatchItem(
            name: "Recursos personalizados",
            description: "Biblioteca para organizar archivos importados.",
            fileName: "custom_resources"
        ),
        PatchItem(
            name: "Configuración",
            description: "Opciones de personalización de Yeuri External.",
            fileName: "settings"
        )
    ]

    func toggle(_ item: PatchItem) {
        guard let index = items.firstIndex(where: { $0.id == item.id }) else {
            return
        }

        items[index].isEnabled.toggle()
    }
}
