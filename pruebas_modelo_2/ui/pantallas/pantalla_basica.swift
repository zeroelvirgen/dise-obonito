import SwiftUI

struct PantallaBasica: View {
    @Environment(ControladorGeneral.self) var controlador
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.morado, Color.azul],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack {
                
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack {
                        ForEach(controlador.usuarios) { un_usuario in
                            NavigationLink {
                            pantalla_perfil(un_usuario: un_usuario)
                            } label: {
                                EtiquetaUsuarioPerfil(usuario: un_usuario)
                                    .padding(3)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
                .frame(height: 180)
                
                ScrollView(.vertical) {
                    LazyVStack {
                        ForEach(controlador.mensajes) { un_mensaje in
                            NavigationLink {
                                PantallaMensaje(un_mensaje: un_mensaje)
                            } label: {
                                PrevistaMensaje(mensaje: un_mensaje)
                                    .padding()
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                
                Spacer()
                
                Text("Agregar un hola mundo")
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.black.opacity(0.2))
                    .cornerRadius(10)
                    .onTapGesture {
                        controlador.agregar_mensajes()
                    }
                
                NavigationLink {
                    RegistrarUsuario()
                } label: {
                    Text("Agregar usuario")
                        .bold()
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.verdemelamuerdes)
                        .cornerRadius(12)
                }
                .padding()
                
                Spacer()
            }
        }
    }
}

#Preview {
   NavigationStack {
       PantallaBasica()
   }
   .environment(ControladorGeneral())
}
