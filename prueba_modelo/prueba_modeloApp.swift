//
//  prueba_modeloApp.swift
//  prueba_modelo
//
//  Created by alumno on 3/2/26.
//

import SwiftUI

@main
struct PruebasModeloApp: App {
    
    @State var controlador = ControladorGeneral()
    
    var body: some Scene {
        WindowGroup {
            NavegadorBasico()
                .environment(controlador)
        }
    }
}
