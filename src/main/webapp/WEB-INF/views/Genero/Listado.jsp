<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/listado-styles.css">
            <title>Listado de Géneros</title>
        </head>

        <body>
            <div align="center">
                <h3>Listado de Géneros</h3>
                <hr />
                <a href="${pageContext.request.contextPath}/pelicula/index">Volver al Inicio</a> |
                <a href="${pageContext.request.contextPath}/genero/registrar"><b>+ Nuevo Género</b></a>
                <br>
                <br>
                <table border="1">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nombre</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="genero" items="${bGenero}">
                            <tr>
                                <td>${genero.genero_id}</td>
                                <td>${genero.nombre}</td>
                                <td>
                                    <a class="btn btn-blue"
                                        href="<c:url value='/genero/detalle/${genero.genero_id}' />">Ver</a>
                                    <a class="btn btn-orange"
                                        href="<c:url value='/genero/editar/${genero.genero_id}' />">Editar</a>
                                    <a class="btn btn-red"
                                        href="<c:url value='/genero/borrar/${genero.genero_id}' />">X</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </body>

        </html>