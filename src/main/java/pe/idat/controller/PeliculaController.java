package pe.idat.controller;

import java.util.Collection;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import pe.idat.entity.Pelicula;
import pe.idat.service.GeneroService; // IMPORTANTE: Importar el servicio
import pe.idat.service.PeliculaService;
import pe.idat.service.PosterService; // IMPORTANTE: Importar el servicio

@Controller
@RequestMapping("/pelicula")
public class PeliculaController {

    @Autowired
    private PeliculaService peliculaService;    
    
    @Autowired
    private GeneroService generoService; // Inyectamos servicio de Géneros
    
    @Autowired
    private PosterService posterService; // Inyectamos servicio de Posters
    
    public PeliculaController() {}
    
    @GetMapping("/index")
    public String index_GET() {
        return "index";
    }

    @GetMapping("/listado")
    public String listar_GET(Map map) {
        Collection<Pelicula> pelicula = peliculaService.findAll();
        map.put("bPelicula", pelicula);
        return "Pelicula/Listado";
    }
    
    @GetMapping("/registrar")
    public String registrar_GET(Model model) {
        Pelicula peliculaNull = new Pelicula();
        model.addAttribute("pelicula", peliculaNull);
        
        // --- AGREGADO: Enviamos las listas para los Selects ---
        model.addAttribute("bGeneros", generoService.findAll());
        model.addAttribute("bPosters", posterService.findAll());
        // -----------------------------------------------------
        
        return "Pelicula/Registrar";
    }
    
    @PostMapping("/registrar")
    public String registrar_POST(Pelicula pelicula) {
        peliculaService.insert(pelicula);       
        return "redirect:/pelicula/listado";
    }
    
    @GetMapping("/editar/{pelicula_id}")
    public String editar_GET(Model model, @PathVariable Integer pelicula_id) {
        Pelicula peliculaLoad = peliculaService.findById(pelicula_id);
        model.addAttribute("pelicula", peliculaLoad);
        
        // --- AGREGADO: Necesario para editar las relaciones también ---
        model.addAttribute("bGeneros", generoService.findAll());
        model.addAttribute("bPosters", posterService.findAll());
        // ------------------------------------------------------------
        
        return "Pelicula/Editar";
    }
    
    @PostMapping("/editar/{pelicula_id}")
    public String editar_POST(Pelicula peliculaEdit) {
        peliculaService.update(peliculaEdit);       
        return "redirect:/pelicula/listado";
    }
    
    @GetMapping("/borrar/{pelicula_id}")
    public String borrar_GET(Model model, @PathVariable Integer pelicula_id) {
        Pelicula peliculaLoad = peliculaService.findById(pelicula_id);
        model.addAttribute("pelicula", peliculaLoad);
        return "Pelicula/Borrar";
    }
    
    @PostMapping("/borrar/{pelicula_id}")
    public String borrar_POST(Pelicula pelicula) {
        peliculaService.delete(pelicula.getPelicula_id());      
        return "redirect:/pelicula/listado";
    }
    
    @GetMapping("/detalle/{pelicula_id}")
    public String detalle_GET(Model model, @PathVariable Integer pelicula_id) {
        Pelicula peliculaLoad = peliculaService.findById(pelicula_id);
        model.addAttribute("pelicula", peliculaLoad);
        return "Pelicula/Detalle";
    }
}