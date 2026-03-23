//
//  pantalla_perfil.swift
//  conexion_api
//
//  Created by alumno on 3/20/26.
//


import SwiftUI

struct PerfilPantalla: View {
    
    @State private var mostrarAlertaCerrarSesion = false
    @State private var notificaciones = true
    @State private var imagenPerfil = "user.default"
    
    var body: some View {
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
                    

                    VStack {
                        Image(imagenPerfil)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 120, height: 120)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.white, lineWidth: 4))
                            .shadow(radius: 10)
                        
                        Text("Juan Pérez")
                            .font(.title2)
                            .bold()
                        
                        Text("juan.perez@correo.com")
                            .foregroundColor(.gray)
                    }
                    .padding(.top, 20)
                    
                    
                    // Botón para editar perfil
                    VStack(spacing: 20) {
                        Button(action: {
                            // Acción para editar perfil
                        }) {
                            Text("Editar perfil")
                                .foregroundColor(.green)
                                .bold()
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.green, lineWidth: 2)
                                )
                        }
                    }
                    .padding(.horizontal)
                    
                    // Botón para cerrar sesión
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    PerfilPantalla()
}
