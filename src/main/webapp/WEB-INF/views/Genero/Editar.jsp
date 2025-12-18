<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Editar Género</title>

                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/formulario-styles.css">

            </head>

            <body>
                <div align="center">
                    <h3>Editar Género</h3>

                    <form:form method="post" modelAttribute="genero">
                        <form:hidden path="genero_id" />

                        ID: ${genero.genero_id} <br />
                        Nombre:
                        <form:input path="nombre" required="true" /> <br /><br />

                        <button type="submit">Actualizar</button>
                        <button type="button"
                            onclick="location.href='${pageContext.request.contextPath}/genero/listado'">Cancelar</button>
                    </form:form>
                </div>
            </body>

            </html>