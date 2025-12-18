package pe.idat.controller;

import java.io.IOException;
import java.util.Collection;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import pe.idat.entity.Poster;
import pe.idat.service.PosterService;

@Controller
@RequestMapping("/poster")
public class PosterController {

    @Autowired
    private PosterService posterService;

    @GetMapping("/listado")
    public String listar_GET(Model model) {
        Collection<Poster> posters = posterService.findAll();
        model.addAttribute("bPosters", posters);
        return "Poster/Listado";
    }

    @GetMapping("/registrar")
    public String registrar_GET(Model model) {
        Poster posterNull = new Poster();
        model.addAttribute("poster", posterNull);
        return "Poster/Registrar";
    }

    @PostMapping("/registrar")
    public String registrar_POST(@RequestParam("picture") MultipartFile picture) throws IOException {
        if (!picture.isEmpty()) {
            Poster poster = new Poster();
            poster.setFile_name(picture.getOriginalFilename().toString());
            poster.setFile_imagen(picture.getBytes());
            posterService.insert(poster);
        }
        return "redirect:/poster/listado";
    }

    @GetMapping("/editar/{poster_id}")
    public String editar_GET(Model model, @PathVariable Integer poster_id) {
        Poster posterLoad = posterService.findById(poster_id);
        model.addAttribute("poster", posterLoad);
        return "Poster/Editar";
    }

    @PostMapping("/editar/{poster_id}")
    public String editar_POST(@PathVariable Integer poster_id, @RequestParam("picture") MultipartFile picture)
            throws IOException {
        if (!picture.isEmpty()) {
            Poster poster = new Poster();
            poster.setPoster_id(poster_id);
            poster.setFile_name(picture.getOriginalFilename());
            poster.setFile_imagen(picture.getBytes());
            posterService.update(poster);
        }
        return "redirect:/poster/listado";
    }

    @GetMapping("/borrar/{poster_id}")
    public String borrar_GET(Model model, @PathVariable Integer poster_id) {
        Poster posterLoad = posterService.findById(poster_id);
        model.addAttribute("poster", posterLoad);
        return "Poster/Borrar";
    }

    @PostMapping("/borrar/{poster_id}")
    public String borrar_POST(@PathVariable Integer poster_id, Model model) {
        try {
            posterService.delete(poster_id);
            return "redirect:/poster/listado";
        } catch (Exception e) {
            // Si hay error, mostrar página de error con mensaje amigable
            model.addAttribute("errorTipo", "Póster");
            model.addAttribute("errorMensaje", e.getMessage());
            return "Error";
        }
    }

    @GetMapping("/detalle/{poster_id}")
    public String detalle_GET(Model model, @PathVariable Integer poster_id) {
        Poster posterLoad = posterService.findById(poster_id);
        model.addAttribute("poster", posterLoad);
        return "Poster/Detalle";
    }
}