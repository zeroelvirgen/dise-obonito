//
//  pantalla_detalles_mensaje.swift
//  pruebas_modelo_2
//
//  Created by alumno on 3/13/26.
//

import SwiftUI

struct PantallaMensaje: View{
    var un_mensaje: Mensaje
    
    var body: some View{
        ZStack {
            LinearGradient(
                colors: [.azul, .morado],
                startPoint: .bottom,
                endPoint: .top
            )
            .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    Image(systemName: "envelope.open.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                    
                    Text("Detalle del Mensaje")
                        .font(.title2)
                        .bold()
                        .foregroundStyle(.white)
                }
                
                Divider()
                    .background(Color.white.opacity(0.5))
                
                Text("Contenido:")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
                
                Text("\(un_mensaje.texto)")
                    .font(.body)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.leading)
                
                Spacer()
            }
            .padding(30)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                Color(Color.moradooscuro)
                    .opacity(0.85)
            )
            .cornerRadius(30)
            .overlay(
                RoundedRectangle(cornerRadius: 30)
                    .stroke(Color.white.opacity(0.2), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.4), radius: 10, x: 0, y: 10)
            .padding()
        }
    }
}
