import SwiftUI

enum CamposRegistrarUsuario: String {
    case nombre = "nombre"
    case apodo = "apodo"
    case edad = "edad"
    case instagram = "instagram"
}

struct RegistrarUsuario: View {
    @Environment(ControladorGeneral.self) var controlador
    @Environment(\.dismiss) var salir
    
    @State var nombre: String = ""
    @State var instagram: String = ""
    @State var edad: String = ""
    @State var apodo: String = ""
    
    @State var error_ui: ErrorUI? = nil

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.azul, Color.purple],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack {
                GroupBox() {


               
                    Text("Registrar un usuario")
                        .font(.headline)
                    
                    CampoTexto(
                        entrada: $nombre,
                        placeholder: "Nombre",
                        error: error_ui,
                        id: CamposRegistrarUsuario.nombre.rawValue
                    )
                    
                    CampoTexto(
                        entrada: $apodo,
                        placeholder: "Apodo",
                        error: error_ui,
                        id: CamposRegistrarUsuario.apodo.rawValue
                    )
                    
                    TextField("Edad", text: $edad)
                        .textFieldStyle(.roundedBorder)
                    
                    TextField("Instagram", text: $instagram)
                        .textFieldStyle(.roundedBorder)
                    if error_ui != nil {
                        Text("Hay un problema, por favor resuelve")
                            .foregroundColor(.red)
                            .bold()
                    }
                    Button(action: {
                        validar_entradas()
                    }){
                        HStack {
                            Text("Agregar usuario")
                            Image(systemName: "person.fill.badge.plus")
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                }
                .padding()
            }
        }
    }
    
    func validar_entradas() {
        if nombre.isEmpty {
            error_ui = ErrorUI(
                campo: CamposRegistrarUsuario.nombre.rawValue,
                error: "No tienes nombre, no seas webudo y ponte uno",
                nivel_de_error: .gravitsimo
            )
            return
        }
        
        if apodo.isEmpty {
            error_ui = ErrorUI(
                campo: CamposRegistrarUsuario.apodo.rawValue,
                error: "Apodo no valido, por favor selecciona otro",
                nivel_de_error: .gravitsimo
            )
            return
        }
        
        controlador.agregar_usuario(crear_usuario())
        
        apodo = ""
        nombre = ""
        edad = ""
        instagram = ""
        
        salir()
    }
    
    func crear_usuario() -> Usuario {
        return Usuario(
            nombre: nombre,
            edad: Int(edad) ?? 0,
            apodo: apodo,
            instagram: instagram
        )
    }
}

#Preview {
    RegistrarUsuario()
        .environment(ControladorGeneral())
}
