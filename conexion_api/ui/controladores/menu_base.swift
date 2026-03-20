//
//  menu_base.swift
//  conexion_api
//
//  Created by alumno on 3/18/26.
//

import SwiftUI

struct MenuBase: View {
    @Environment(ControladorGeneral.self) var controlador
    
    var body: some View {
        TabView{
            Tab("Publicaciones", systemImage: "tray.and.arrow.down.fill"){
                Inicio()
            }
            .badge(controlador.publicaciones.count)
            
            Tab("Perfil", systemImage: "person.crop.circle"){
                Text("pantalla de perfil")
            }
            Tab("Configuracion", systemImage: "gearshape"){
                ConfiguracionesPantalla()
            }
            .badge("!")
        }
    }

}
 
#Preview {
    MenuBase ()
        .environment(ControladorGeneral())
}
