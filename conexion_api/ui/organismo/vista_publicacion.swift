//
//  publicacion.swift
//  conexion_api
//
//  Created by alumno on 3/23/26.
//

import SwiftUI

struct VistaPublicacion: View {
    var publicacion: Publicacion
    
    var body: some View {
        ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        
                        Text(publicacion.title)
                            .font(.title)
                            .bold()
                        
                        if let usuario = publicacion.usuario {
                            NavigationLink{
                                PantallaUsuario(id: usuario.id)
                            } label: {
                                minivista_usuario(usuario: usuario)
                            }
                        }else {
                            Text("Usuario no disponible")
                                .foregroundColor(.gray)
                        }
                        
                        Divider()
                        
                        Text("Comentarios")
                            .font(.headline)
                        
                        ForEach(publicacion.comentarios ?? []) { comentario in
                            Vistacomentario(comentario: comentario)
                        }
                    }
                    .padding()
                }
                .navigationBarTitleDisplayMode(.inline)
            }
}

#Preview {
    PantallaPublicacion(id: 3)
        .environment(ControladorGeneral())
}
