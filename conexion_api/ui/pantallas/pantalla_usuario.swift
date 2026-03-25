//
//  pantalla_usuario.swift
//  conexion_api
//
//  Created by alumno on 3/25/26.
//

import SwiftUI

struct PantallaUsuario: View {
    
    var id: Int
    
    @State var gestor_usuario = ControladorUsuario()
    @Environment(ControladorGeneral.self) var controladorGeneral
    
    @State private var imagenPerfil = "foto_perfil"
    
    var body: some View {
        NavigationStack {
            ZStack {
                FondoColor()
                
                ScrollView {
                    VStack(spacing: 30) {
                        
                        Text("Perfil")
                            .font(.largeTitle)
                            .bold()
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.pink, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .padding(.top, 40)
                        
                        switch(gestor_usuario.estado){
                            
                        case .descargando:
                            VistaCarga()
                            
                        case .error_en_descarga:
                            Text("Error al descargar hay algún problema")
                                .foregroundColor(.red)
                            
                        case .esperando:
                            if let usuario = gestor_usuario.usuario {
                                
                                VStack {
                                    Image(imagenPerfil)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 120, height: 120)
                                        .clipShape(Circle())
                                        .overlay(Circle().stroke(Color.white, lineWidth: 4))
                                        .shadow(radius: 10)
                                    
                                    Text(usuario.name)
                                        .font(.title2)
                                        .bold()
                                    
                                    Text(usuario.email)
                                        .foregroundColor(.gray)
                                }
                                .padding(.top, 20)
                                

                                let publicacionesUsuario = controladorGeneral.publicaciones.filter {
                                    $0.userId == usuario.id
                                }
                                

                                VStack(alignment: .leading, spacing: 5) {
                                    
                                    Text("Publicaciones")
                                        .font(.headline)
                                        .bold()
                                        .padding(.horizontal)
                                    
                                    if publicacionesUsuario.isEmpty {
                                        Text("No hay publicaciones")
                                            .foregroundColor(.gray)
                                            .padding(.horizontal)
                                    }
                                    
                                    ForEach(publicacionesUsuario) { post in
                                        
                                        NavigationLink(destination: PantallaPublicacion(id: post.id)) {
                                            
                                            VStack(alignment: .leading, spacing: 10) {
                                                Text(post.title)
                                                    .font(.headline)
                                                    .foregroundStyle(.pink)
                                                
                                                Text(post.body)
                                                    .font(.subheadline)
                                                    .foregroundStyle(.black)
                                                    .lineLimit(2)
                                            }
                                            .padding()
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(
                                                RoundedRectangle(cornerRadius: 15)
                                                    .fill(Color.white.opacity(0.8))
                                            )
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 15)
                                                    .stroke(Color.pink.opacity(0.3), lineWidth: 1)
                                            )
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 4)
                                        }
                                    }
                                }
                                .padding(.top, 10)
                                
                            } else {
                                Text("error404")
                            }
                        }
                        
                        Spacer()
                    }
                }
            }
            .onAppear {
                gestor_usuario.descargar_usuario(id: id)
                controladorGeneral.descargar_publicaciones()
            }
        }
    }
}

#Preview {
    PantallaUsuario(id: 4)
        .environment(ControladorGeneral())
}
