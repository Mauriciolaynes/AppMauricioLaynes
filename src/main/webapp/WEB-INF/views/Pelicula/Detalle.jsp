<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html>

	<head>
		<link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
		<link rel="stylesheet" href="${pageContext.request.contextPath}/css/detalle-styles.css">
		<meta charset="UTF-8">
		<title>borrar</title>
	</head>

	<body>
		<div align="center">
			<h3>¡Pelicula - Detalle!</h3>
			<b>Pelicula ID: </b>${pelicula.pelicula_id}<br>
			<b>Titulo: </b>${pelicula.titulo} <br>
			<b>Año: </b>S/${pelicula.año} <br>
			<b>Descripcion: </b>${pelicula.descripcion}<br>
			<b>imdb: </b>${pelicula.imdb}<br><br>

			<button type="button" onclick="location.href='/inicio/pelicula/listado'">Volver</button>
		</div>
	</body>

	</html>