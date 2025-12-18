<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
            <!DOCTYPE html>
            <html>

            <head>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/formulario-styles.css">
                <meta charset="UTF-8">
                <title>Registrar Usuario</title>
            </head>

            <body>
                <div align="center">
                    <h3>Registrar Nuevo Usuario</h3>

                    <form:form name="" method="post" modelAttribute="usuario">
                        Nombre:
                        <form:input type="text" path="nombre" /> <br>
                        Email:
                        <form:input type="text" path="email" /> <br>
                        Contraseña:
                        <form:input type="text" path="password" /> <br>
                        Celular:
                        <form:input type="text" path="celular" /> <br>

                        <button type="submit">Guardar</button>
                        <button type="button"
                            onclick="location.href='${pageContext.request.contextPath}/usuario/listado'">Cancelar</button>
                    </form:form>
                </div>
            </body>

            </html>