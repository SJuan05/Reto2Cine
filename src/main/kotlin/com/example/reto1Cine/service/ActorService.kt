package com.example.reto1Cine.service

import com.example.reto1Cine.model.Actor
import com.example.reto1Cine.repository.ActorRepository
import org.springframework.stereotype.Service

@Service
class ActorService (private val repository: ActorRepository){
    fun listar(): List<Actor> = repository.obtenerTodos()

    fun buscar(id: Int): Actor? = repository.buscarPorId(id)

    fun guardar(actor: Actor) = repository.guardar(actor)

    fun borrar(id_actor: Int) {
        repository.borrarPorId(id_actor)
    }
}