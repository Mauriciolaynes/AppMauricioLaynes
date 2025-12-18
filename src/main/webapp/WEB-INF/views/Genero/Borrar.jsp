<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Borrar Género</title>

                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/formulario-styles.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/borrar-styles.css">

            </head>

            <body>
                <div align="center">
                    <h3>¡Eliminar - Género!</h3>

                    <form:form method="post" modelAttribute="genero">
                        ID:
                        <form:input path="genero_id" readonly="true" /> <br />
                        Nombre:
                        <form:input path="nombre" readonly="true" /> <br /><br />

                        <p>¿Está seguro de borrar?</p>
                        <button type="submit">Sí, borrar</button>
                        <button type="button"
                            onclick="location.href='${pageContext.request.contextPath}/genero/listado'">Cancelar</button>
                    </form:form>
                </div>
            </body>

            </html>