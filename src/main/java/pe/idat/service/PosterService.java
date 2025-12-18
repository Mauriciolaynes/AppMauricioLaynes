package pe.idat.service;

import java.util.Collection;
import pe.idat.entity.Poster;

public interface PosterService {
    public abstract void insert(Poster poster);
    public abstract void update(Poster poster);
    public abstract void delete(Integer poster_id);
    public abstract Poster findById(Integer poster_id);
    public abstract Collection<Poster> findAll();
}