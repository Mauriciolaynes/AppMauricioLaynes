package pe.idat.service;

import java.util.Collection;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import pe.idat.entity.Poster;
import pe.idat.repository.PosterRepository;

@Service
public class PosterServiceImpl implements PosterService {

    @Autowired
    private PosterRepository repository;

    @Override
    @Transactional
    public void insert(Poster poster) {
        repository.save(poster);
    }

    @Override
    @Transactional
    public void update(Poster poster) {
        repository.save(poster);
    }

    @Override
    @Transactional
    public void delete(Integer poster_id) {
        repository.deleteById(poster_id);
    }

    @Override
    @Transactional(readOnly = true)
    public Poster findById(Integer poster_id) {
        return repository.findById(poster_id).orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public Collection<Poster> findAll() {
        return repository.findAll();
    }
}