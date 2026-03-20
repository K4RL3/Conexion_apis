//
//  color_de_fondo.swift
//  conexion_api
//
//  Created by alumno on 3/20/26.
//

import SwiftUI

struct FondoColor: View {
    
    var body: some View {
            ZStack {
                RadialGradient(
                    gradient: Gradient(colors: [
                        Color.pink.opacity(0.5),
                        Color.white,
                        Color.pink.opacity(0.3),
                        Color.purple.opacity(0.2)
                    ]),
                    center: .topLeading,
                    startRadius: 50,
                    endRadius: 600
                )
                .ignoresSafeArea()

                GrupoManchas()

                Circle()
                    .fill(Color.white.opacity(0.25))
                    .frame(width: 180)
                    .blur(radius: 40)
                    .offset(x: -120, y: -250)
                
                Circle()
                    .fill(Color.white.opacity(0.2))
                    .frame(width: 140)
                    .blur(radius: 30)
                    .offset(x: 140, y: 200)
                
            }
    }
    
    struct GrupoManchas: View {
        var body: some View {
            ZStack {
                Mancha(color: .pink, size: 260, x: -150, y: -100)
                Mancha(color: .purple, size: 220, x: 140, y: -200)
                Mancha(color: .pink, size: 300, x: 100, y: 250)
                Mancha(color: .red, size: 180, x: -120, y: 300)
            }
        }
    }
    
    struct Mancha: View {
        var color: Color
        var size: CGFloat
        var x: CGFloat
        var y: CGFloat
        
        var body: some View {
            Circle()
                .fill(color.opacity(0.25))
                .frame(width: size)
                .blur(radius: size / 2.5)
                .offset(x: x, y: y)
        }
    }
}

#Preview {
    FondoColor()
}
