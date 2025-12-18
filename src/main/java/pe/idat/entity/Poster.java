package pe.idat.entity;

import java.io.Serializable;
import java.util.Base64;
import jakarta.persistence.*;
import org.apache.tika.Tika;

@Entity
@Table(name="posters")
public class Poster implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer poster_id;

    @Column(name = "file_name")
    private String file_name;

    @Column(columnDefinition="longblob")
    private byte[] file_imagen;

    // Relación Uno a Uno (Inversa)
    // mappedBy apunta al campo 'poster' dentro de la clase Pelicula
    @OneToOne(mappedBy = "poster") 
    private Pelicula pelicula;

    public Poster() {}

    public Poster(Integer poster_id, String file_name, byte[] file_imagen) {
        this.poster_id = poster_id;
        this.file_name = file_name;
        this.file_imagen = file_imagen;
    }

    // Getters y Setters
    public Integer getPoster_id() { return poster_id; }
    public void setPoster_id(Integer poster_id) { this.poster_id = poster_id; }

    public String getFile_name() { return file_name; }
    public void setFile_name(String file_name) { this.file_name = file_name; }

    public byte[] getFile_imagen() { return file_imagen; }
    public void setFile_imagen(byte[] file_imagen) { this.file_imagen = file_imagen; }

    public Pelicula getPelicula() { return pelicula; }
    public void setPelicula(Pelicula pelicula) { this.pelicula = pelicula; }

    // --- Método para mostrar imagen en JSP/Thymeleaf ---
	public String getBase64Image() {
		return Base64.getEncoder().encodeToString(this.file_imagen);
	}
	
	public String getTypeImage() {
		return new Tika().detect(this.file_imagen);				
	}

}