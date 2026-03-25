//
//  vistacomentario.swift
//  conexion_api
//
//  Created by alumno on 3/23/26.
//

import SwiftUI

struct Vistacomentario: View {
    var comentario: Comentario
        
        var body: some View {
            VStack(alignment: .leading, spacing: 5) {
                
                Text(comentario.name)
                    .font(.caption)
                    .foregroundStyle(.pink)
                
                Text(comentario.body)
                    .foregroundStyle(.black)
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
        }
}


