<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
            <!DOCTYPE html>
            <html>

            <head>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/listado-styles.css">
                <meta charset="UTF-8">
                <title>Listado de Pósters</title>
            </head>

            <body>
                <div align="center">
                    <h3>Listado de Pósters</h3>
                    <hr />
                    <a href="${pageContext.request.contextPath}/pelicula/index">Volver al Inicio</a> |
                    <a href="${pageContext.request.contextPath}/poster/registrar"><b>+ Nuevo Póster</b></a>
                    <br>
                    <br>
                    <table border="1">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Imagen</th>
                                <th>Nombre de Archivo</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="poster" items="${bPosters}">
                                <tr>
                                    <td>${poster.poster_id}</td>
                                    <td>${poster.file_name}</td>
                                    <td>
                                        <img src="data:${poster.getTypeImage()};base64,${poster.getBase64Image()}"
                                            width="35px" height="35px" border="1">
                                    </td>
                                    <td>
                                        <a class="btn btn-blue"
                                            href="${pageContext.request.contextPath}/poster/detalle/${poster.poster_id}">Ver</a>
                                        <a class="btn btn-orange"
                                            href="${pageContext.request.contextPath}/poster/editar/${poster.poster_id}">Editar</a>
                                        <a class="btn btn-red"
                                            href="${pageContext.request.contextPath}/poster/borrar/${poster.poster_id}">X</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </body>

            </html>