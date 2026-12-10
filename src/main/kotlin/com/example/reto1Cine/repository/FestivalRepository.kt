package com.example.reto1Cine.repository

import com.example.reto1Cine.model.Festival
import com.github.doyaaaaaken.kotlincsv.dsl.csvReader
import com.github.doyaaaaaken.kotlincsv.dsl.csvWriter
import org.springframework.stereotype.Repository
import java.io.File
import java.nio.file.Files
import java.nio.file.Path

/**
 * @author [Julio Peris Mazuecos]
 * Entidad: Festivales
 */
@Repository
class FestivalRepository {

    private val rutaAcceso: Path = Path.of("src/main/resources/data/festivales.csv")
    private val festivales = mutableListOf<Festival>()

    init {
        if (Files.exists(rutaAcceso)) {
            val archivo: File = rutaAcceso.toFile()
            val filas = csvReader { delimiter = ';' }.readAllWithHeader(archivo)
            filas.forEach { fila ->
                festivales.add(
                    Festival(
                        id = fila["id"]?.toInt() ?: 0,
                        nombre = fila["nombre"] ?: "",
                        ciudad = fila["ciudad"] ?: "",
                        mes = fila["mes"] ?: "",
                        edicion = fila["edicion"]?.toInt() ?: 0,
                        cartel = fila["cartel"] ?: ""
                    )
                )
            }
        }
    }

    private fun volcarDatos() {
        val archivo: File = rutaAcceso.toFile()
        archivo.parentFile.mkdirs()

        val filas = festivales.map {
            listOf(it.id.toString(), it.nombre, it.ciudad, it.mes, it.edicion.toString(), it.cartel)
        }
        val cabeceras = listOf("id", "nombre", "ciudad", "mes", "edicion", "cartel")

        csvWriter { delimiter = ';' }.writeAll(listOf(cabeceras) + filas, archivo)
    }

    fun leerTodos(): MutableList<Festival> = festivales

    fun buscarPorId(id: Int): Festival? = festivales.find { it.id == id }

    fun guardar(festival: Festival) {
        val index = festivales.indexOfFirst { it.id == festival.id }
        if (index != -1) {
            festivales[index] = festival
        } else {
            val nuevoId = (festivales.maxOfOrNull { it.id } ?: 0) + 1
            festivales.add(festival.copy(id = nuevoId))
        }
        volcarDatos()
    }

    fun borrarPorId(id: Int) {
        festivales.removeAll { it.id == id }
        volcarDatos()
    }
}