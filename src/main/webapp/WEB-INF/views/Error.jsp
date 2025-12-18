<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Error - No se puede eliminar</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/borrar-styles.css">

            <style>
                /* Estilos específicos para la página de error */
                .error-container {
                    max-width: 700px;
                    margin: 60px auto;
                    text-align: center;
                    animation: errorSlideIn 0.5s ease-out;
                }

                @keyframes errorSlideIn {
                    from {
                        opacity: 0;
                        transform: translateY(-30px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .error-icon-container {
                    margin-bottom: 30px;
                }

                .error-icon {
                    font-size: 6rem;
                    animation: iconBounce 2s ease-in-out infinite;
                }

                @keyframes iconBounce {

                    0%,
                    100% {
                        transform: scale(1) rotate(0deg);
                    }

                    50% {
                        transform: scale(1.1) rotate(-5deg);
                    }
                }

                .error-card {
                    background: white;
                    padding: 40px;
                    border-radius: var(--radius-xl);
                    box-shadow: var(--shadow-xl);
                    border-top: 5px solid var(--danger-color);
                }

                .error-title {
                    font-size: 2rem;
                    color: var(--danger-color);
                    margin-bottom: 20px;
                    font-weight: 700;
                }

                .error-subtitle {
                    font-size: 1.3rem;
                    color: var(--gray-700);
                    margin-bottom: 30px;
                }

                .error-message-box {
                    background: linear-gradient(135deg, #fff3cd 0%, #ffe8a5 100%);
                    border: 2px solid var(--warning-color);
                    border-radius: var(--radius-lg);
                    padding: 25px;
                    margin: 30px 0;
                    text-align: left;
                }

                .error-message-box h3 {
                    color: #856404;
                    margin-bottom: 15px;
                    font-size: 1.2rem;
                }

                .error-message-box p {
                    color: #856404;
                    font-size: 1.05rem;
                    line-height: 1.6;
                    margin: 0;
                }

                .error-actions {
                    display: flex;
                    gap: 15px;
                    justify-content: center;
                    margin-top: 35px;
                    flex-wrap: wrap;
                }

                .error-actions button {
                    min-width: 180px;
                }

                .info-box {
                    background: var(--gray-50);
                    border-left: 4px solid var(--primary-color);
                    padding: 20px;
                    border-radius: var(--radius-md);
                    margin-top: 25px;
                    text-align: left;
                }

                .info-box h4 {
                    color: var(--primary-color);
                    margin-bottom: 10px;
                }

                .info-box ul {
                    margin: 10px 0;
                    padding-left: 25px;
                }

                .info-box li {
                    color: var(--gray-700);
                    margin: 8px 0;
                }
            </style>
        </head>

        <body>
            <div class="error-container">
                <div class="error-card">
                    <div class="error-icon-container">
                        <div class="error-icon">🚫</div>
                    </div>

                    <h1 class="error-title">No se puede eliminar ${errorTipo}</h1>
                    <p class="error-subtitle">Esta acción no está permitida</p>

                    <div class="error-message-box">
                        <h3>⚠️ Motivo:</h3>
                        <p>${errorMensaje}</p>
                    </div>

                    <div class="info-box">
                        <h4>💡 ¿Qué puedes hacer?</h4>
                        <ul>
                            <c:if test="${errorTipo == 'Género'}">
                                <li>Elimina todas las películas que usan este género</li>
                                <li>O reasigna las películas a otro género antes de eliminarlo</li>
                            </c:if>
                            <c:if test="${errorTipo == 'Póster'}">
                                <li>Elimina la película que usa este póster</li>
                                <li>O asigna otro póster a la película antes de eliminarlo</li>
                            </c:if>
                        </ul>
                    </div>

                    <div class="error-actions">
                        <button type="button" onclick="history.back()" class="btn btn-secondary">
                            ← Volver Atrás
                        </button>
                        <button type="button"
                            onclick="location.href='${pageContext.request.contextPath}/pelicula/index'"
                            class="btn-primary">
                            🏠 Ir al Inicio
                        </button>
                    </div>
                </div>
            </div>
        </body>

        </html>