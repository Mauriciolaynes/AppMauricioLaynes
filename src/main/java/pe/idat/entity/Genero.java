package pe.idat.entity;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

import jakarta.persistence.*;

@Entity
@Table(name="generos")
public class Genero implements Serializable {
    
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer genero_id;

    @Column(nullable = false, unique = true)
    private String nombre;

    // Relación Uno a Muchos (Inversa)
    // 'mappedBy' indica que la dueña de la relación es la entidad 'Pelicula' (campo 'genero')
    // CascadeType.ALL permite que si borras un género, pasen cosas con las películas (opcional)
    @OneToMany(mappedBy = "genero", cascade = CascadeType.ALL) 
    private List<Pelicula> peliculas = new ArrayList<>();

    public Genero() {}

    public Genero(Integer genero_id, String nombre) {
        this.genero_id = genero_id;
        this.nombre = nombre;
    }

    // Getters y Setters
    public Integer getGenero_id() { return genero_id; }
    public void setGenero_id(Integer genero_id) { this.genero_id = genero_id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public List<Pelicula> getPeliculas() { return peliculas; }
    public void setPeliculas(List<Pelicula> peliculas) { this.peliculas = peliculas; }
}