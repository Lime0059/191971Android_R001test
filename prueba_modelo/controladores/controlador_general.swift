//
//  controlador_general.swift
//  prueba_modelo
//
//  Created by alumno on 3/2/26.
//
import Foundation
import SwiftUI

@Observable
class ControladorGeneral{
    public var mensajes:[Mensaje]
    public var usuarios:[Usuario]
    
    init(){
        self.mensajes = []
    }
    
    func agregar_mensaje() {
        mensajes += [Mensaje(texto: "mensaje de: \(mensajes.count + 1)", id_usuario: nil)]
    }
    
    func agregar_usuario(){
        usuarios.append(usuario_nuevo)
    }
}
