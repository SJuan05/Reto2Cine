package com.example.reto1Cine.service

import com.example.reto1Cine.model.Festival
import com.example.reto1Cine.repository.FestivalRepository
import org.springframework.stereotype.Service

/**
 * @author [Julio Peris Mazuecos]
 * Entidad: Festivales
 */
@Service
class FestivalService(private val repository: FestivalRepository) {

    fun listar(): List<Festival> = repository.leerTodos()

    fun buscar(id: Int): Festival? = repository.buscarPorId(id)

    fun guardar(festival: Festival) = repository.guardar(festival)

    fun borrar(id: Int) = repository.borrarPorId(id)
}