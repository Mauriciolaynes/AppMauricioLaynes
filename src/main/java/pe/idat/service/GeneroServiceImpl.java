package pe.idat.service;

import java.util.Collection;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import pe.idat.entity.Genero;
import pe.idat.repository.GeneroRepository;

@Service
public class GeneroServiceImpl implements GeneroService {

    @Autowired
    private GeneroRepository repository;

    @Override
    @Transactional
    public void insert(Genero genero) {
        repository.save(genero);
    }

    @Override
    @Transactional
    public void update(Genero genero) {
        repository.save(genero);
    }

    @Override
    @Transactional
    public void delete(Integer genero_id) {
        // Verificar si el género está siendo usado por alguna película
        Genero genero = repository.findById(genero_id).orElse(null);

        if (genero != null && genero.getPeliculas() != null && !genero.getPeliculas().isEmpty()) {
            throw new RuntimeException(
                    "No se puede eliminar el género porque hay películas asociadas. Por favor, elimina o reasigna las películas primero.");
        }

        repository.deleteById(genero_id);
    }

    @Override
    @Transactional(readOnly = true)
    public Genero findById(Integer genero_id) {
        return repository.findById(genero_id).orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public Collection<Genero> findAll() {
        return repository.findAll();
    }
}