//
//  minivista_usuario.swift
//  conexion_api
//
//  Created by alumno on 3/23/26.
//

import SwiftUI

struct minivista_usuario: View {
    var usuario: Usuario
    
    var body: some View {
        HStack(spacing: 12) {
            
            Image(systemName: "person.circle.fill")
                .font(.largeTitle)
                .foregroundStyle(.pink)
            
            Text(usuario.name)
                .font(.headline)
                .foregroundStyle(.black)
            
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white.opacity(0.8))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.pink.opacity(0.4), lineWidth: 1)
        )
    }
}
