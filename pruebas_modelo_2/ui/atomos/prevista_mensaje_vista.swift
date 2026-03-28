//
//  prevista_mensaje_vista.swift
//  pruebas_modelo_2
//
//  Created by Jadzia Gallegos on 06/03/26.
//
import SwiftUI

struct PrevistaMensaje: View {
    var mensaje: Mensaje
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: "message.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 35, height: 35)
                .foregroundStyle(.white.opacity(0.8))
                .padding(10)
                .background(Color.blue.opacity(0.3))
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("\(mensaje.id_usuario ?? "Anónimo")")
                        .font(.caption)
                        .bold()
                        .foregroundStyle(Color.azul.opacity(0.8))
                    
                    Spacer()
                }
                
                Text("\(mensaje.texto)")
                    .font(.subheadline)
                    .foregroundStyle(.white)
                    .lineLimit(1)
            }
            
            Spacer()
        }
        .padding()
        .frame(height: 80)
        .background(
            Color(Color.moradooscuro)
            .opacity(0.85)
        )
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    ZStack {
        PrevistaMensaje(mensaje: mensajes_falsos[0])
            .padding()
    }
}
