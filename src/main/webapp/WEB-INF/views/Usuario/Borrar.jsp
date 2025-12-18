<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!-- Librería Spring Form -->
	<%@taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

		<!DOCTYPE html>
		<html>

		<head>
			<link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
			<link rel="stylesheet" href="${pageContext.request.contextPath}/css/formulario-styles.css">
			<link rel="stylesheet" href="${pageContext.request.contextPath}/css/borrar-styles.css">
			<meta charset="UTF-8">
			<title>Borrar</title>
		</head>

		<body>
			<div align="center">
				<h3>¡Eliminar - Usuario!</h3>

				<!-- Formulario Spring -->
				<form:form name="" method="post" modelAttribute="usuario">
					Usuario ID:
					<form:input type="number" path="usuario_id" readonly="true" /> <br>
					Nombre:
					<form:input type="text" path="nombre" readonly="true" />

					<p>¿Está seguro de borrar?</p>

					<button type="submit">Si, borrar</button>
					<button type="button"
						onclick="location.href='${pageContext.request.contextPath}/usuario/listado'">Cancelar</button>
				</form:form>
			</div>
		</body>

		</html>