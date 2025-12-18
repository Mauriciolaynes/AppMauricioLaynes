package pe.idat.controller;

import java.util.Collection;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import pe.idat.entity.Usuario;
import pe.idat.service.UsuarioService;

@Controller
@RequestMapping("/usuario")
public class UsuarioController {

    @Autowired
    private UsuarioService usuarioService;

    @GetMapping("/listado")
    public String listar_GET(Model model) {
        Collection<Usuario> usuarios = usuarioService.findAll();
        model.addAttribute("bUsuario", usuarios);
        return "Usuario/Listado";
    }

    @GetMapping("/registrar")
    public String registrar_GET(Model model) {
        Usuario usuarioNull = new Usuario();
        model.addAttribute("usuario", usuarioNull);
        return "Usuario/Registrar";
    }

    @PostMapping("/registrar")
    public String registrar_POST(Usuario usuario) {
        usuarioService.insert(usuario);
        return "redirect:/usuario/listado";
    }

    @GetMapping("/editar/{usuario_id}")
    public String editar_GET(Model model, @PathVariable Integer usuario_id) {
        Usuario usuarioLoad = usuarioService.findById(usuario_id);
        model.addAttribute("usuario", usuarioLoad);
        return "Usuario/Editar";
    }

    @PostMapping("/editar/{usuario_id}")
    public String editar_POST(@PathVariable Integer usuario_id, Usuario usuarioEdit) {
        
        // 1. Recuperamos al usuario original desde la BD
        Usuario usuarioOriginal = usuarioService.findById(usuario_id);
        
        // 2. Lógica de CONTRASEÑA:
        // Si el campo password viene VACÍO o NULO desde el formulario, 
        // significa que el usuario NO quiere cambiar su clave.
        // Entonces, le volvemos a poner la clave original.
        if (usuarioEdit.getPassword() == null || usuarioEdit.getPassword().isEmpty()) {
            usuarioEdit.setPassword(usuarioOriginal.getPassword());
        }
        
        // 3. Aseguramos el ID correcto
        usuarioEdit.setUsuario_id(usuario_id);
        
        // 4. Mantenemos las relaciones (Peliculas vistas)
        // Como el formulario simple no edita las películas, 
        // recuperamos la lista que ya tenía para no perderla.
        usuarioEdit.setPeliculasVistas(usuarioOriginal.getPeliculasVistas());
        
        // 5. Guardamos la actualización
        usuarioService.update(usuarioEdit);
        
        return "redirect:/usuario/listado";
    }

    @GetMapping("/borrar/{usuario_id}")
    public String borrar_GET(Model model, @PathVariable Integer usuario_id) {
        Usuario usuarioLoad = usuarioService.findById(usuario_id);
        model.addAttribute("usuario", usuarioLoad);
        return "Usuario/Borrar";
    }

    @PostMapping("/borrar/{usuario_id}")
    public String borrar_POST(Usuario usuario) {
        usuarioService.delete(usuario.getUsuario_id());
        return "redirect:/usuario/listado";
    }

    @GetMapping("/detalle/{usuario_id}")
    public String detalle_GET(Model model, @PathVariable Integer usuario_id) {
        Usuario usuarioLoad = usuarioService.findById(usuario_id);
        model.addAttribute("usuario", usuarioLoad);
        return "Usuario/Detalle";
    }
}