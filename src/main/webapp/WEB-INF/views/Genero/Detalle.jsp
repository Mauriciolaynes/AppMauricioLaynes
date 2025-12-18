<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Detalle del Género</title>

            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/detalle-styles.css">

        </head>

        <body>
            <div align="center">
                <h3>Detalle del Género</h3>
                <p><strong>ID:</strong> ${genero.genero_id}</p>
                <p><strong>Nombre:</strong> ${genero.nombre}</p>
                <hr />
                <button type="button" onclick="location.href='/inicio/genero/listado'">Volver al Listado</button>
            </div>
        </body>

        </html>