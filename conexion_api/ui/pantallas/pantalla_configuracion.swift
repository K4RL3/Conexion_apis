//
//  pantalla_configuracion.swift
//  conexion_api
//
//  Created by alumno on 3/20/26.
//

import SwiftUI

struct ConfiguracionesPantalla: View {
    
    @State private var notificaciones = true
    @State private var mostrarAlertaCerrarSesion = false
    
    var body: some View {
        ZStack {
            FondoColor()
            
            ScrollView {
                VStack(spacing: 30) {
                    
                    Text("Configuración")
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
                    
                    VStack(spacing: 20) {
                        Toggle(isOn: $notificaciones) {
                            Label("Notificaciones", systemImage: "bell.fill")
                        }
                        .toggleStyle(.switch)
                        .padding()
                        .background(RoundedRectangle(cornerRadius: 20).fill(Color.white.opacity(0.8)))
                        .shadow(color: .pink.opacity(0.3), radius: 8)
                        
                    }
                    .padding(.horizontal)
                    
                    VStack(spacing: 20) {
                        
                        Button(action: {
                            mostrarAlertaCerrarSesion = true
                        }) {
                            Text("Cerrar sesión")
                                .foregroundColor(.pink)
                                .bold()
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.pink, lineWidth: 2)
                                )
                        }
                        .alert("¿Estás seguro de cerrar sesión?", isPresented: $mostrarAlertaCerrarSesion) {
                            Button("Cancelar", role: .cancel) { }
                            Button("Cerrar sesión", role: .destructive) {}
                        }
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    ConfiguracionesPantalla()
}
