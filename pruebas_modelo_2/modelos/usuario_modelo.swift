//
//  usuario.swift
//  pruebas_modelo_2
//
//  Created by Jadzia Gallegos on 02/03/26.
//

import Foundation

struct Usuario: Identifiable{
    let id = UUID()
    
    let nombre: String
    let edad: Int
    
    let apodo: String
    let instagram: String
    
    let conectado: Bool = false
}
