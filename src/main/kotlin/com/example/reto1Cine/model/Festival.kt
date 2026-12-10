package com.example.reto1Cine.model
/**
 * @author [Julio Peris Mazuecos]
 * Entidad: Festivales
 */
data class Festival(
    var id: Int,
    var nombre: String,
    var ciudad: String,
    var mes: String,
    var edicion: Int,
    var cartel: String
)