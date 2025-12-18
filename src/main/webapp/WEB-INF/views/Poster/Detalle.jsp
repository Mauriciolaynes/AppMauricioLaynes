<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
            <!DOCTYPE html>
            <html>

            <head>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/detalle-styles.css">
                <meta charset="UTF-8">
                <title>Detalle del Poster</title>
            </head>

            <body>
                <div align="center">
                    <h3>Detalle del Poster</h3>
                    <p><strong>ID:</strong> ${poster.poster_id}</p>
                    <p><strong>Nombre:</strong> ${poster.file_name}</p>
                    <b>Imagen: </b> <br> <img src="data:${poster.getTypeImage()};base64,${poster.getBase64Image()}"
                        width="35px" height="35px" border="1"><br>

                    <hr />
                    <button type="button" onclick="location.href='/inicio/poster/listado'">Volver al Listado</button>
                </div>
            </body>

            </html>