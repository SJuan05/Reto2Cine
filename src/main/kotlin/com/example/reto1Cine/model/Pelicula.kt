package com.example.reto1Cine.model

/**
 * @author [Aarón García Juan]
 * Entidad: Peliculas
 */
data class Pelicula(
    var id: Int,
    var titulo: String,
    var director: String,
    var duracion: Int,
    var puntuacion: Double,
    var imagen: String
)
