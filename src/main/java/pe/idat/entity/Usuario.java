package pe.idat.entity;

import java.io.Serializable;
import java.util.HashSet;
import java.util.Set;
import jakarta.persistence.*;

@Entity
@Table(name="usuarios")
public class Usuario implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer usuario_id;

    @Column(nullable = false, unique = true)
    private String email;

    @Column(nullable = false)
    private String password;

    @Column
    private String nombre;

    @Column
    private String celular;

    // RELACIÓN MUCHOS A MUCHOS
    // Esto creará una tabla intermedia llamada 'usuarios_peliculas'
    @ManyToMany
    @JoinTable(
        name = "usuarios_peliculas", // Nombre de la tabla intermedia
        joinColumns = @JoinColumn(name = "usuario_id"), // FK de este lado
        inverseJoinColumns = @JoinColumn(name = "pelicula_id") // FK del otro lado
    )
    private Set<Pelicula> peliculasVistas = new HashSet<>();

    public Usuario() {}

    public Usuario(Integer usuario_id, String email, String nombre) {
        this.usuario_id = usuario_id;
        this.email = email;
        this.nombre = nombre;
    }

    // Getters y Setters
    public Integer getUsuario_id() { return usuario_id; }
    public void setUsuario_id(Integer usuario_id) { this.usuario_id = usuario_id; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    
    public String getCelular() { return celular; }
    public void setCelular(String celular) { this.celular = celular; }

    public Set<Pelicula> getPeliculasVistas() { return peliculasVistas; }
    public void setPeliculasVistas(Set<Pelicula> peliculasVistas) { this.peliculasVistas = peliculasVistas; }
}