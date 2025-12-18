package pe.idat.controller;

import java.util.Collection;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import pe.idat.entity.Genero;
import pe.idat.service.GeneroService;

@Controller
@RequestMapping("/genero")
public class GeneroController {

    private final GeneroService generoService;

    @Autowired
    public GeneroController(GeneroService generoService) {
        this.generoService = generoService;
    }

    @GetMapping("/listado")
    public String listarGeneros(Model model) {
        Collection<Genero> generos = generoService.findAll();
        model.addAttribute("bGenero", generos);
        return "Genero/Listado";
    }

    @GetMapping("/registrar")
    public String mostrarFormularioRegistro(Model model) {
        Genero generoNull = new Genero();
        model.addAttribute("genero", generoNull);
        return "Genero/Registrar";
    }

    @PostMapping("/registrar")
    public String registrarGenero(Genero genero) {
        generoService.insert(genero);
        return "redirect:/genero/listado";
    }

    @GetMapping("/editar/{genero_id}")
    public String mostrarFormularioEdicion(Model model, @PathVariable Integer genero_id) {
        Genero generoLoad = generoService.findById(genero_id);
        model.addAttribute("genero", generoLoad);
        return "Genero/Editar";
    }

    @PostMapping("/editar/{genero_id}")
    public String editarGenero(Genero generoEdit) {
        generoService.update(generoEdit);
        return "redirect:/genero/listado";
    }

    @GetMapping("/borrar/{genero_id}")
    public String mostrarFormularioBorrado(Model model, @PathVariable Integer genero_id) {
        Genero generoLoad = generoService.findById(genero_id);
        model.addAttribute("genero", generoLoad);
        return "Genero/Borrar";
    }

    @PostMapping("/borrar/{genero_id}")
    public String borrarGenero(@PathVariable Integer genero_id, Model model) {
        try {
            generoService.delete(genero_id);
            return "redirect:/genero/listado";
        } catch (Exception e) {
            // Si hay error, mostrar página de error con mensaje amigable
            model.addAttribute("errorTipo", "Género");
            model.addAttribute("errorMensaje", e.getMessage());
            return "Error";
        }
    }

    @GetMapping("/detalle/{genero_id}")
    public String verDetalle(Model model, @PathVariable Integer genero_id) {
        Genero generoLoad = generoService.findById(genero_id);
        model.addAttribute("genero", generoLoad);
        return "Genero/Detalle";
    }
}