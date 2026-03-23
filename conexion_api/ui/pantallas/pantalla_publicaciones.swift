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
                            
                            /*VStack(spacing: 20) {
                                Text("\(controlador.publicacion?.title ?? "")")
                                    .font(.largeTitle)
                                    .bold()
                                
                                ScrollView {
                                    VStack(spacing: 15) {
                                        
                                        ForEach(controlador.publicacion?.comentarios ?? []) { comentario in
                                            
                                            VStack(alignment: .leading, spacing: 5) {
                                                Text(comentario.body)
                                                Text(comentario.name)
                                                    .font(.caption)
                                                    .foregroundStyle(.pink)
                                            }
                                            .padding()
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(
                                                RoundedRectangle(cornerRadius: 15)
                                                    .fill(Color.white.opacity(0.8))
                                            )
                                        }
                                    }
                                    .padding()
                                }
                            }
                            .padding()*/
                            
                            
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
    PantallaPublicacion(id: 2)
        .environment(ControladorGeneral())
}


#Preview {
    PantallaPublicacion(id: 1)
        .environment(ControladorGeneral())
}
