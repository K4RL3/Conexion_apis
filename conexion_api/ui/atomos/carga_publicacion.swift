//
//  carga_publicacion.swift
//  conexion_api
//
//  Created by alumno on 3/20/26.
//

import SwiftUI

struct VistaCarga: View {
    
    @State private var animar = true
    
    var body: some View {
        ZStack {
            VStack(spacing: 30) {
                ZStack {
                    
                    Circle()
                        .fill(Color.pink.opacity(0.08))
                        .frame(width: 120)
                        .blur(radius: 20)
                        .scaleEffect(animar ? 1.2 : 0.8)
                    
                    Circle()
                        .fill(Color.white.opacity(0.4))
                        .frame(width: 70)
                        .blur(radius: 10)
                    
                    ProgressView()
                        .tint(.pink)
                        .scaleEffect(1.5)
                }
                .animation(
                    .easeInOut(duration: 1.5)
                    .repeatForever(autoreverses: true),
                    value: animar
                )
                

            }
        }

    }
}

#Preview {
    VistaCarga()
}
