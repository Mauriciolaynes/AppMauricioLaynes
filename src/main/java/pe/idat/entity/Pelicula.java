package pe.idat.entity;

import java.io.Serializable;
import java.util.HashSet;
import java.util.Set;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "peliculas")
public class Pelicula implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer pelicula_id;

    @Column(unique = true, nullable = false)
    private String titulo;

    @Column
    private String año;

    @Column
    private String descripcion;

    @Column
    private Double imdb;

    // --- RELACIONES AGREGADAS ---

    // 1. Relación MUCHOS a UNO con Genero
    // (Muchas películas pertenecen a un género)
    // Crea la columna 'genero_id' (Foreign Key) en la tabla 'peliculas'
    @ManyToOne
    @JoinColumn(name = "genero_id", nullable = false)
    private Genero genero;

    // 2. Relación UNO a UNO con Poster
    // (Una película tiene un poster específico)
    // Crea la columna 'poster_id' (Foreign Key) en la tabla 'peliculas'
    // IMPORTANTE: nullable = true permite que una película NO tenga póster
    // o que el póster se desasocie antes de eliminar la película
    @OneToOne
    @JoinColumn(name = "poster_id", referencedColumnName = "poster_id", nullable = true)
    private Poster poster;

    // 3. Relación MUCHOS a MUCHOS con Usuario (Lado Inverso)
    // Esto sirve para saber qué usuarios han visto esta película.
    // 'mappedBy' apunta al nombre de la lista en la clase Usuario.java
    @ManyToMany(mappedBy = "peliculasVistas")
    private Set<Usuario> usuarios = new HashSet<>();

    // --- CONSTRUCTORES ---

    public Pelicula() {
    }

    public Pelicula(Integer pelicula_id, String titulo, String año, String descripcion, Double imdb) {
        this.pelicula_id = pelicula_id;
        this.titulo = titulo;
        this.año = año;
        this.descripcion = descripcion;
        this.imdb = imdb;
    }

    // --- GETTERS Y SETTERS ---

    public Integer getPelicula_id() {
        return pelicula_id;
    }

    public void setPelicula_id(Integer pelicula_id) {
        this.pelicula_id = pelicula_id;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getAño() {
        return año;
    }

    public void setAño(String año) {
        this.año = año;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public Double getImdb() {
        return imdb;
    }

    public void setImdb(Double imdb) {
        this.imdb = imdb;
    }

    // Getters y Setters de las Relaciones

    public Genero getGenero() {
        return genero;
    }

    public void setGenero(Genero genero) {
        this.genero = genero;
    }

    public Poster getPoster() {
        return poster;
    }

    public void setPoster(Poster poster) {
        this.poster = poster;
    }

    public Set<Usuario> getUsuarios() {
        return usuarios;
    }

    public void setUsuarios(Set<Usuario> usuarios) {
        this.usuarios = usuarios;
    }
}