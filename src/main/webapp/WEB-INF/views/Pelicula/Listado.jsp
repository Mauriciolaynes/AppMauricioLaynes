<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/listado-styles.css">
            <title>Listado de Películas</title>
        </head>

        <body>
            <div align="center">
                <h2>Listado de Películas</h2>

                <a href="${pageContext.request.contextPath}/pelicula/index">Volver al Inicio</a> |
                <a href="${pageContext.request.contextPath}/pelicula/registrar"><b>+ Nueva Película</b></a>
                <br><br>

                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Póster</th>
                            <th>Título</th>
                            <th>Género</th>
                            <th>Año</th>
                            <th>Descripción</th>
                            <th>IMDB</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="pelicula" items="${bPelicula}">
                            <tr>
                                <td>${pelicula.pelicula_id}</td>

                                <td><img src="data:imagen/${pelicula.poster.getTypeImage()};base64,${pelicula.poster.getBase64Image()}"
                                        width="35px" height="35px" border="1"><br></td>

                                <td><b>${pelicula.titulo}</b></td>

                                <td>${pelicula.genero.nombre}</td>

                                <td>${pelicula.año}</td>
                                <td>${pelicula.descripcion}</td>
                                <td>⭐ ${pelicula.imdb}</td>

                                <td>
                                    <a class="btn btn-blue"
                                        href="${pageContext.request.contextPath}/pelicula/detalle/${pelicula.pelicula_id}">Ver</a>
                                    <a class="btn btn-orange"
                                        href="${pageContext.request.contextPath}/pelicula/editar/${pelicula.pelicula_id}">Editar</a>
                                    <a class="btn btn-red"
                                        href="${pageContext.request.contextPath}/pelicula/borrar/${pelicula.pelicula_id}">X</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </body>

        </html>