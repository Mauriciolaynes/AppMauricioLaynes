package pe.idat.service;

import java.util.Collection;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

import pe.idat.entity.Pelicula;
import pe.idat.repository.PeliculaRepository;

@Service
public class PeliculaServiceImpl implements PeliculaService {

    @Autowired
    private PeliculaRepository repository;

    @PersistenceContext
    private EntityManager entityManager;

    public PeliculaServiceImpl() {}

    @Override
    @Transactional
    public void insert(Pelicula pelicula) {
        repository.save(pelicula);
    }

    @Override
    @Transactional
    public void update(Pelicula pelicula) {
        repository.save(pelicula);
    }

    @Override
    @Transactional
    public void delete(Integer pelicula_id) {
        // --- SOLUCIÓN FINAL (SQL PURO) ---
        // Al usar nativeQuery para TODO, Hibernate no valida estados de objetos en memoria.
        
        // PASO 0: Averiguar si tiene un Poster asociado para borrarlo después
        // Hacemos un try-catch por si la película no tiene poster o ya no existe
        Integer posterId = null;
        try {
            Object result = entityManager.createNativeQuery("SELECT poster_id FROM peliculas WHERE pelicula_id = :id")
                    .setParameter("id", pelicula_id)
                    .getSingleResult();
            
            if (result != null) {
                posterId = ((Number) result).intValue();
            }
        } catch (Exception e) {
            // Si no encuentra la película o el poster, continuamos sin error
        }

        // PASO 1: Borrar la relación en la tabla intermedia (usuarios_peliculas)
        entityManager.createNativeQuery("DELETE FROM usuarios_peliculas WHERE pelicula_id = :id")
                .setParameter("id", pelicula_id)
                .executeUpdate();

        // PASO 2: Borrar la Película
        entityManager.createNativeQuery("DELETE FROM peliculas WHERE pelicula_id = :id")
                .setParameter("id", pelicula_id)
                .executeUpdate();
        
        // PASO 3: Borrar el Póster (Si existía)
        // Esto es importante para limpiar la BD y no dejar imágenes huérfanas
        if (posterId != null) {
            entityManager.createNativeQuery("DELETE FROM posters WHERE poster_id = :id")
                    .setParameter("id", posterId)
                    .executeUpdate();
        }
    }

    @Override
    @Transactional(readOnly=true)
    public Pelicula findById(Integer pelicula_id) {
        return repository.findById(pelicula_id).orElse(null);
    }

    @Override
    @Transactional(readOnly=true)
    public Collection<Pelicula> findAll() {
        return repository.findAll();
    }
}