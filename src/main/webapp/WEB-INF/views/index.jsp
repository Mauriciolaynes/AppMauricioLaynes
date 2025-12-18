<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Página de Inicio</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/index-styles.css">

</head>
<body>

    <div class="container">
        
        <div class="hero-section">
            <h1 class="hero-title">Gestor de Cine</h1>
            <p class="hero-subtitle">Bienvenido al panel de administración. Selecciona una opción:</p>
        </div>

        <div class="menu-grid">
            
            <a class="menu-card" href="${pageContext.request.contextPath}/pelicula/listado">
                <h3 style="color: #3498db;">🎬 Películas</h3>
                <p>Gestionar catálogo de filmes</p>
            </a>

            <a class="menu-card" href="${pageContext.request.contextPath}/genero/listado">
                <h3 style="color: #e67e22;">🎭 Géneros</h3>
                <p>Administrar categorías</p>
            </a>

            <a class="menu-card" href="${pageContext.request.contextPath}/usuario/listado">
                <h3 style="color: #2ecc71;">👥 Usuarios</h3>
                <p>Control de acceso y perfiles</p>
            </a>

            <a class="menu-card" href="${pageContext.request.contextPath}/poster/listado">
                <h3 style="color: #9b59b6;">🖼️ Pósteres</h3>
                <p>Galería de imágenes</p>
            </a>
            
        </div>
    </div>

</body>
</html>