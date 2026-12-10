PRAGMA foreign_keys = ON;

-- ==========================================
-- MÓDULO PELÍCULAS - AARÓN (Tablas Maestras)
-- ==========================================
CREATE TABLE IF NOT EXISTS peliculas (
                                         id INTEGER PRIMARY KEY AUTOINCREMENT,
                                         titulo TEXT NOT NULL,
                                         director TEXT,
                                         duracion INTEGER,
                                         puntuacion REAL
);

CREATE TABLE IF NOT EXISTS generos (
                                       id INTEGER PRIMARY KEY AUTOINCREMENT,
                                       nombre TEXT NOT NULL UNIQUE,
                                       descripcion TEXT
);

-- ==========================================
-- MÓDULO ACTORES - MANEL (Tablas Maestras)
-- ==========================================
CREATE TABLE IF NOT EXISTS actores (
                                       actor_id INTEGER PRIMARY KEY AUTOINCREMENT,
                                       nombre TEXT NOT NULL,
                                       nacionalidad TEXT,
                                       edad INTEGER,
                                       foto TEXT,
                                       cache REAL
);

CREATE TABLE IF NOT EXISTS personajes (
                                          personaje_id INTEGER PRIMARY KEY AUTOINCREMENT,
                                          nombre TEXT NOT NULL,
                                          rol TEXT,
                                          lineas_guion INTEGER,
                                          foto TEXT,
                                          minutos_en_pantalla INTEGER
);

-- ==========================================
-- MÓDULO FESTIVALES - JULIO (Tablas Maestras)
-- ==========================================
CREATE TABLE IF NOT EXISTS festivales (
                                          id INTEGER PRIMARY KEY AUTOINCREMENT,
                                          nombre TEXT NOT NULL,
                                          ciudad TEXT NOT NULL,
                                          mes TEXT NOT NULL,
                                          edicion INTEGER NOT NULL,
                                          cartel TEXT NOT NULL,
                                          foto TEXT NOT NULL,
                                          dotacion_acumulada REAL DEFAULT 0.0
);

CREATE TABLE IF NOT EXISTS premios (
                                       id INTEGER PRIMARY KEY AUTOINCREMENT,
                                       nombre TEXT NOT NULL,
                                       categoria TEXT NOT NULL,
                                       dotacion REAL NOT NULL,
                                       organizador TEXT NOT NULL,
                                       foto TEXT NOT NULL
);

-- ==========================================
-- TABLAS INTERMEDIAS N:M (Internas y Cruzadas)
-- ==========================================

-- 1. Aarón (Interna): Películas <-> Géneros
CREATE TABLE IF NOT EXISTS peliculas_generos (
                                                 pelicula_id INTEGER NOT NULL,
                                                 genero_id INTEGER NOT NULL,
                                                 es_principal INTEGER DEFAULT 0,
                                                 PRIMARY KEY (pelicula_id, genero_id),
    FOREIGN KEY (pelicula_id) REFERENCES peliculas(id) ON DELETE CASCADE,
    FOREIGN KEY (genero_id) REFERENCES generos(id) ON DELETE CASCADE
    );

-- 2. Aarón (Cruzada con Manel): Películas <-> Personajes
CREATE TABLE IF NOT EXISTS peliculas_personajes (
                                                    pelicula_id INTEGER NOT NULL,
                                                    personaje_id INTEGER NOT NULL,
                                                    papel_actor TEXT,
                                                    PRIMARY KEY (pelicula_id, personaje_id),
    FOREIGN KEY (pelicula_id) REFERENCES peliculas(id) ON DELETE CASCADE,
    FOREIGN KEY (personaje_id) REFERENCES personajes(personaje_id) ON DELETE CASCADE
    );

-- 3. Manel (Interna): Actores <-> Personajes
CREATE TABLE IF NOT EXISTS actores_personajes (
                                                  actor_id INTEGER NOT NULL,
                                                  personaje_id INTEGER NOT NULL,
                                                  anyo INTEGER,
                                                  PRIMARY KEY (actor_id, personaje_id),
    FOREIGN KEY (actor_id) REFERENCES actores(actor_id) ON DELETE CASCADE,
    FOREIGN KEY (personaje_id) REFERENCES personajes(personaje_id) ON DELETE CASCADE
    );

-- 4. Manel (Cruzada con Julio): Actores <-> Premios
CREATE TABLE IF NOT EXISTS actores_premios (
                                               actor_id INTEGER NOT NULL,
                                               premio_id INTEGER NOT NULL,
                                               cantidad INTEGER NOT NULL DEFAULT 1,
                                               PRIMARY KEY (actor_id, premio_id),
    FOREIGN KEY (actor_id) REFERENCES actores(actor_id) ON DELETE CASCADE,
    FOREIGN KEY (premio_id) REFERENCES premios(id) ON DELETE CASCADE
    );

-- 5. Julio (Interna): Festivales <-> Premios
CREATE TABLE IF NOT EXISTS festivales_premios (
                                                  id_festival INTEGER NOT NULL,
                                                  id_premio INTEGER NOT NULL,
                                                  anio_concesion INTEGER NOT NULL,
                                                  PRIMARY KEY (id_festival, id_premio),
    FOREIGN KEY (id_festival) REFERENCES festivales(id) ON DELETE CASCADE,
    FOREIGN KEY (id_premio) REFERENCES premios(id) ON DELETE CASCADE
    );

-- 6. Julio (Cruzada con Aarón): Festivales <-> Géneros
CREATE TABLE IF NOT EXISTS festivales_generos (
                                                  id_festival INTEGER NOT NULL,
                                                  id_genero INTEGER NOT NULL,
                                                  peso_programacion REAL NOT NULL,
                                                  PRIMARY KEY (id_festival, id_genero),
    FOREIGN KEY (id_festival) REFERENCES festivales(id) ON DELETE CASCADE,
    FOREIGN KEY (id_genero) REFERENCES generos(id) ON DELETE CASCADE
    );