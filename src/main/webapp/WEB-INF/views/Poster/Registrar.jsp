<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
		<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
			<!DOCTYPE html>
			<html>

			<head>
				<link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
				<link rel="stylesheet" href="${pageContext.request.contextPath}/css/formulario-styles.css">
				<meta charset="UTF-8">
				<title>Registrar Póster</title>
			</head>

			<body>
				<div align="center">
					<h3>Registrar Nuevo Póster</h3>

					<form:form name="" method="post" action="" modelAttribute="poster" enctype="multipart/form-data">
						Imagen <br>
						<input type="file" name="picture" accept="image/*"
							onchange="document.getElementById('id_picture').src = window.URL.createObjectURL(this.files[0])">
						<br>
						<br>
						<br>
						<img id="id_picture" width="100px" height="100px" border="1">
						<br>
						<button type="submit">Guardar</button>
						<button type="button"
							onclick="location.href='${pageContext.request.contextPath}/poster/listado'">Cancelar</button>
					</form:form>
				</div>
			</body>

			</html>