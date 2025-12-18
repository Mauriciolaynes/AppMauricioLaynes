package pe.idat.service;

import java.util.Collection;

import pe.idat.entity.Pelicula;

public interface PeliculaService 
{
	//se define las operaciones a la BD
	public abstract void insert(Pelicula pelicula);
	public abstract void update(Pelicula pelicula);
	public abstract void delete(Integer pelicula_id);
	public abstract Pelicula findById(Integer pelicula_id);
	public abstract Collection<Pelicula> findAll();
}
