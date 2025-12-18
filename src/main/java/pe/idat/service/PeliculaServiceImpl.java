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

    public PeliculaServiceImpl() {
    }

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
        // --- SOLUCIÓN MEJORADA: NO ELIMINAR EL PÓSTER ---
        // Al eliminar una película, SOLO se elimina la película.
        // El póster permanece en la base de datos y puede ser reutilizado por otras
        // películas.

        // PASO 1: Desasociar el póster de la película (establecer poster_id en NULL)
        // Esto evita errores de restricción de clave foránea
        entityManager.createNativeQuery("UPDATE peliculas SET poster_id = NULL WHERE pelicula_id = :id")
                .setParameter("id", pelicula_id)
                .executeUpdate();

        // PASO 2: Borrar la relación en la tabla intermedia (usuarios_peliculas)
        entityManager.createNativeQuery("DELETE FROM usuarios_peliculas WHERE pelicula_id = :id")
                .setParameter("id", pelicula_id)
                .executeUpdate();

        // PASO 3: Borrar la Película
        entityManager.createNativeQuery("DELETE FROM peliculas WHERE pelicula_id = :id")
                .setParameter("id", pelicula_id)
                .executeUpdate();

        // NOTA: El póster NO se elimina y queda disponible para otras películas
        // Si deseas eliminar pósters huérfanos (sin películas asociadas),
        // puedes crear un método de limpieza separado en PosterService
    }

    @Override
    @Transactional(readOnly = true)
    public Pelicula findById(Integer pelicula_id) {
        return repository.findById(pelicula_id).orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public Collection<Pelicula> findAll() {
        return repository.findAll();
    }
}