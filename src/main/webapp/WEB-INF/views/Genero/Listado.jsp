<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
        <hr/>
        <a href="/idat/pelicula/index">Index</a> | 
		<a href="/idat/genero/registrar">Registrar</a>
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
                            <a href="<c:url value='/genero/editar/${genero.genero_id}' />">Editar</a> |
                            <a href="<c:url value='/genero/borrar/${genero.genero_id}' />">Borrar</a> |
                            <a href="<c:url value='/genero/detalle/${genero.genero_id}' />">Detalle</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>