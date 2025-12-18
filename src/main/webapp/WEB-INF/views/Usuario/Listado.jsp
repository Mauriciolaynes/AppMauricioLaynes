<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/listado-styles.css">
            <meta charset="UTF-8">
            <title>Listado de Usuarios</title>
        </head>

        <body>
            <div align="center">
                <h3>Listado de Usuarios</h3>
                <hr />
                <a href="${pageContext.request.contextPath}/pelicula/index">Volver al Inicio</a> |
                <a href="${pageContext.request.contextPath}/usuario/registrar"><b>+ Nuevo Usuario</b></a>
                <br>
                <br>
                <table border="1">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nombre</th>
                            <th>Email</th>
                            <th>Celular</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="usuario" items="${bUsuario}">
                            <tr>
                                <td>${usuario.usuario_id}</td>
                                <td>${usuario.nombre}</td>
                                <td>${usuario.email}</td>
                                <td>${usuario.celular}</td>
                                <td>
                                    <a class="btn btn-blue"
                                        href="<c:url value='/usuario/detalle/${usuario.usuario_id}' />">Ver</a>
                                    <a class="btn btn-orange"
                                        href="<c:url value='/usuario/editar/${usuario.usuario_id}' />">Editar</a>
                                    <a class="btn btn-red"
                                        href="<c:url value='/usuario/borrar/${usuario.usuario_id}' />">X</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </body>

        </html>