<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!-- Librería Spring Form -->
<%@taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/formulario-styles.css">
<meta charset="UTF-8">
<title>editar</title>
</head>
<body>
	<div align="center">
		<h3>¡Pelicula - Editar!</h3>
		
		<!-- Formulario Spring -->
		<form:form name="" method="post" modelAttribute="pelicula">
			Pelicula ID: <form:input type="number" path="pelicula_id" readonly="true"/> <br>
			Titulo: <form:input type="text" path="titulo"/> <br>
			Año: <form:input type="text" path="año"/> <br>
			Descripcion: <form:input type="text" path="descripcion"/> <br>
			imdb: <form:input type="text" path="imdb"/> <br><br>
			
			<button type="submit">Guardar</button>
			<button type="button" onclick="location.href='/idat/pelicula/listado'">Cancelar</button>
		</form:form>
	</div>
</body>
</html>