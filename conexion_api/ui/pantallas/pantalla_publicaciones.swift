//
//  pantalla_publicaciones.swift
//  conexion_api
//
//  Created by alumno on 3/18/26.
//

import SwiftUI

struct PantallaPublicacion: View {
    var id: Int
    @Environment(ControladorGeneral.self) var controlador
    
    var body: some View {
        NavigationStack {
            ZStack {
                FondoColor()
                VStack{
                    Group {
                        
                        switch(controlador.estado){
                            
                        case .descargando_publicacion:
                            VStack(spacing: 10) {
                                VistaCarga()
                                Text("Descargando datos")
                                    .foregroundStyle(.pink)
                            }
                            
                        case .en_espera:
                            if let publicacion = controlador.publicacion{
                                VistaPublicacion(publicacion: publicacion)
                            }
                            else{
                                Text("Error en la descarga")
                            }
                            
                        case .error_en_descarga:
                            Text("Existe un error en la descarga")
                                .foregroundStyle(.red)
                            
                        default:
                            Text("que haces aqui?")
                                .foregroundColor(.white)
                        }
                    }
                }
               

                }
            }
            .onAppear {
                controlador.descargar_publicacion(id: id)
            }
        }
    }

#Preview {
    PantallaPublicacion(id: 1)
        .environment(ControladorGeneral())
}
