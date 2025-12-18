<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

    <!-- Librería Spring Form -->
    <%@taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
        <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

            <!DOCTYPE html>
            <html>

            <head>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/formulario-styles.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/borrar-styles.css">
                <meta charset="UTF-8">
                <title>borrar</title>
            </head>

            <body>
                <div align="center">
                    <h3>¡Eliminar - Poster!</h3>

                    <!-- Formulario Spring -->
                    <form:form method="post" modelAttribute="poster">
                        ID:
                        <form:input type="number" path="poster_id" readonly="true" /> <br>
                        Nombre:
                        <form:input type="text" path="file_name" />
                        Imagen: </b><img src="data:${poster.getTypeImage()};base64,${poster.getBase64Image()}"
                            width="35px" height="35px" border="1"><br>

                        </p>

                        <p>¿Está seguro de borrar esta imagen?</p>

                        <button type="submit">Sí, borrar </button>
                        <button type="button"
                            onclick="location.href='${pageContext.request.contextPath}/poster/listado'">Cancelar</button>
                    </form:form>
                </div>
            </body>

            </html>