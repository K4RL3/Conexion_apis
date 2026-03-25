//
//  controlador_usuario.swift
//  conexion_api
//
//  Created by alumno on 3/25/26.
//

// gestionar la descarga y el control de un usuario

import SwiftUI

enum EstadosBasicos{
    case descargando
    case error_en_descarga
    case esperando
}

@Observable
class ControladorUsuario{
    var estado: EstadosBasicos = .esperando
    var usuario: Usuario? = nil
    
    func descargar_usuario(id: Int){
        estado = .descargando
        Task{
            try await Task.sleep(for: .seconds(5))
            
            await _descargar_usuario(id: id)
        }
    }
    
    private func _descargar_usuario(id: Int) async{
        let url_del_usuario: String = "\(url_base)/users/\(id)"
        
        if let usuario_descargado: Usuario = await ServicioAPI.descargar_informacion(desde: url_del_usuario){ //si logramos descargar info pq no hay nil todo esta bien
            usuario = usuario_descargado
            estado = .esperando
        }
        else{ // si recibimos nil entonces algo salio mal y pantalla de error
            estado = .error_en_descarga
        }
    }
}
