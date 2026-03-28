//
//  campo.swift
//  pruebas_modelo_2
//
//  Created by Jadzia Gallegos on 04/03/26.
//
import SwiftUI

struct CampoTexto: View {
    @Binding var entrada: String
    var placeholder: String
    
    var error: ErrorUI?
    var id: String
    
    var body: some View {
        TextField(placeholder, text: $entrada)
            .textFieldStyle(.roundedBorder)
        
        if(error?.campo == id){
            switch error!.nivel_de_error {
                case .gravitsimo:
                GroupBox() {
                    Text(error!.error)
                        .foregroundStyle(Color.red)
                }
                    

                case .nah_solo_advierte:
                    GroupBox() {
                        Text(error!.error)
                                .foregroundStyle(Color.yellow)
                                }
            
                    
                case .ninguno:
                    Text("")
            }
            
        }
    }
}
