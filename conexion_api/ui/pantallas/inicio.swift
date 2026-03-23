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
                        VStack(spacing: 12) {
                            VistaCarga()
                            
                            Text("Cargando publicaciones...")
                                .font(.headline)
                                .foregroundStyle(.pink)
                        }
                        
                    case .en_espera:
                        ScrollView {
                            VStack(spacing: 16) {
                                
                                ForEach(controlador.publicaciones) { publicacion in
                                    
                                    NavigationLink {
                                        PantallaPublicacion(id: publicacion.id)
                                    } label: {
                                        
                                        VStack(alignment: .leading, spacing: 8) {
                                            
                                            Text(publicacion.title)
                                                .font(.headline)
                                                .foregroundStyle(.black)
                                            
                                            Text("Ver publicación")
                                                .font(.caption)
                                                .foregroundStyle(.pink)
                                        }
                                        .padding()
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .background(
                                            RoundedRectangle(cornerRadius: 18)
                                                .fill(Color.white)
                                        )
                                        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
                                    }
                                }
                            }
                            .padding()
                        }
                        
                    case .descargando_publicacion:
                        VStack {
                            VistaCarga()
                            Text("Cargando publicación...")
                                .foregroundStyle(.pink)
                        }
                        
                    case .error_en_descarga:
                        VStack(spacing: 10) {
                            Image(systemName: "wifi.slash")
                                .font(.largeTitle)
                                .foregroundStyle(.red)
                            
                            Text("Sin conexión a internet")
                                .foregroundStyle(.red)
                        }
                    }
                }
            }
            
            // 👇 AQUÍ ESTÁ EL FIX
            .navigationTitle(controlador.estado == .en_espera ? "Inicio" : "")
            .navigationBarTitleDisplayMode(.inline)
        }
        .onAppear {
            controlador.descargar_publicaciones()
        }
    }
}

#Preview {
    Inicio()
        .environment(ControladorGeneral())
}
