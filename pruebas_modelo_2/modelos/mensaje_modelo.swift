//
//  mensaje.swift
//  pruebas_modelo_2
//
//  Created by Jadzia Gallegos on 02/03/26.
//
import Foundation

struct Mensaje: Identifiable{
    let id = UUID()
    let texto: String
    let id_usuario: String?
}
