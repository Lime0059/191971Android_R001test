//
//  pantalla_basica.swift
//  prueba_modelo
//
//  Created by alumno on 3/2/26.
//

import SwiftUI

struct PantallaBasica: View {
    
    @Environment(ControladorGeneral.self) var controlador
    
    var body: some View {
        Text("Esta pantalla me mueve a la siguiente opcion")
        
        ForEach(controlador.mensajes){mensaje in
        
            NavigationLink() {
                Text("Esta es la pantalla del \(mensaje)")
            }
            
            label: {
                Text("Aqui Pulsa el Usuario para ir a la siguiente pantalla de \(mensaje)")
            }
            .onAppear {
                print("hola mnundo soy \(mensaje.texto)")
            }
        }
        Spacer()
        
        Text("Agregar un hola mundo")
            .onTapGesture {
                controlador.agregar_mensaje()
            }
        NavigationLink{
            //Que pantalla debe sobreponer
            label: {
                //Como de bonito se debe ver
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
