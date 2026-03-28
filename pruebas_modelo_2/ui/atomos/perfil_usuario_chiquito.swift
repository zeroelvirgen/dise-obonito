import SwiftUI

struct EtiquetaUsuarioPerfil: View {
    var usuario: Usuario
    
    var body: some View {
        VStack {
            Text("Esta conectado el: ")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.9))
                .padding(.bottom, 1)
                .bold()
            
            ZStack(alignment: .bottom) {
                Image("gallo_con_tenis")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.blue.opacity(0.7), lineWidth: 2))
                    .padding(.bottom)
                    .offset(y: -5)
                
                HStack {
                    Text("\(usuario.apodo)")
                        .font(.caption)
                        .bold()
                        .foregroundStyle(Color.white)
                    
                    Circle()
                        .frame(width: 10)
                        .foregroundStyle(usuario.conectado ? Color.green : Color.red)
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(Capsule().fill(Color.azul.opacity(0.4)))
                .offset(y: 15)
            }
        }
        .padding(.bottom, 25)
        .padding(.horizontal, 20)
        .padding(.top, 20)
        .background(
            Color(Color.moradooscuro)
                .opacity(0.85)
        )
        .cornerRadius(35)
        .overlay(
            RoundedRectangle(cornerRadius: 35)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.3), radius: 5, x: 0.5, y: 8)
    }
}
#Preview {
    EtiquetaUsuarioPerfil(usuario: usuarios_falsos[0])
}
