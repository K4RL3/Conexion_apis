//
//  inicio.swift
//  conexion_api
//
//  Created by alumno on 3/13/26.
//

import SwiftUI


struct Inicio: View {
    @Environment(ControladorGeneral.self) var controlador
    
    var body: some View {
        NavigationStack {
            ZStack {
                
                FondoColor()
                
                Group {
                    
                    switch(controlador.estado){
                        
                    case .descargando_publicaciones:
                        VStack(spacing: 10) {
                            VistaCarga()
                            Text("Cargando, por favor espera")
                                .foregroundStyle(.pink)
                        }
                        
                    case .en_espera:
                        ScrollView {
                            VStack(spacing: 20) {
                                
                                ForEach(controlador.publicaciones){ publicacion in
                                    
                                    NavigationLink{
                                        PantallaPublicacion(id: publicacion.id)
                                    } label: {

                                        Text(publicacion.title)
                                            .padding()
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(
                                                RoundedRectangle(cornerRadius: 20)
                                                    .fill(Color.white.opacity(0.8))
                                            )
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 20)
                                                    .stroke(Color.white.opacity(0.5), lineWidth: 1)
                                            )

                                    }
                                    .simultaneousGesture(TapGesture().onEnded {
                                        controlador.publicacion = nil
                                        controlador.descargar_publicacion(id: publicacion.id)
                                    })
                                }
                            }
                            .padding()
                        }
                        
                    case .descargando_publicacion:
                        VStack {
                            VistaCarga()
                        }
                        
                    case .error_en_descarga:
                        Text("ERROR: Asegúrate de tener wifi!!!")
                            .foregroundStyle(.red)
                    }
                }
            }
        }
    }
}

#Preview {
    Inicio()
        .environment(ControladorGeneral())
}
