<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/formulario-styles.css">
<meta charset="UTF-8">
<title>Registrar Película</title>
</head>
<body>
    <div align="center">
        <h3>¡Película - Registrar!</h3>
        
        <form:form name="" method="post" modelAttribute="pelicula">
            
            Titulo: <br>
            <form:input type="text" path="titulo"/> <br>
            
            Año: <br>
            <form:input type="text" path="año"/> <br>
            
            Descripcion: <br>
            <form:input type="text" path="descripcion"/> <br>
            
            IMDB: <br>
            <form:input type="text" path="imdb"/> <br>
            
            Género: <br>
            <form:select path="genero.genero_id">
                <form:option value="" label="-- Seleccione Género --"/>
                <form:options items="${bGeneros}" itemValue="genero_id" itemLabel="nombre"/>
            </form:select>
            <br>

            Póster: <br>
            <form:select path="poster.poster_id">
                <form:option value="" label="-- Seleccione Póster --"/>
                <form:options items="${bPosters}" itemValue="poster_id" itemLabel="file_name"/>
            </form:select>
            <br><br>
            
            <button type="submit">Guardar</button>
            <button type="button" onclick="location.href='${pageContext.request.contextPath}/pelicula/listado'">Cancelar</button>
            
        </form:form>
    </div>
</body>
</html>