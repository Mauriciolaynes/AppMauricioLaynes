<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/detalle-styles.css">
<meta charset="UTF-8">
<title>Detalle del Usuario</title>
</head>
<body>
    <div align="center">
        
        <h3>Detalle del Usuario</h3>
        <p><strong>ID:</strong> ${usuario.usuario_id}</p>
        <p><strong>Nombre:</strong> ${usuario.nombre}</p>
        <p><strong>Email:</strong> ${usuario.email}</p>
        <p><strong>Celular:</strong> ${usuario.celular}</p>
        <hr/>
        <button type="button" onclick="location.href='${pageContext.request.contextPath}/usuario/listado'">Volver al Listado</button>
    </div>
</body>
</html>