<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/formulario-styles.css">
    <meta charset="UTF-8">
    <title>Editar Usuario</title>
</head>
<body>
    <div align="center">
        <h3>Editar Usuario</h3>
        
        <form:form method="post" modelAttribute="usuario">
            
            <form:hidden path="usuario_id"/>
            
            ID Visible: <b>${usuario.usuario_id}</b> <br/><br/>
            
            Nombre: <br>
            <form:input path="nombre" required="true"/> 
            <br/><br/>
            
            Celular: <br>
            <form:input path="celular"/> 
            <br/><br/>
            
            Email: <br>
            <form:input path="email" required="true" type="email"/> 
            <br/><br/>
            
            Contraseña: <br>
            <form:input path="password" type="text" placeholder="Ingrese nueva contraseña"/> 
            <br/>
            <small>(Si lo dejas vacío, se mantendrá la contraseña anterior)</small>
            <br/><br/>
            
            <button type="submit">Actualizar Datos</button>
            <button type="button" onclick="location.href='${pageContext.request.contextPath}/usuario/listado'">Cancelar</button>
            
        </form:form>
    </div>
</body>
</html>