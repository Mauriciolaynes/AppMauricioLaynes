package pe.idat.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import pe.idat.entity.Poster;

@Repository
public interface PosterRepository extends JpaRepository<Poster, Integer> {

}