//
//  publicacion.swift
//  conexion_api
//
//  Created by alumno on 3/13/26.
//
/// decodable json a swift
/// encodable swift a json
/// codable todas las anteriores

struct Publicacion: Identifiable, Codable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
    
    var comentarios: [Comentario]?
    var usuario: Usuario?
}
