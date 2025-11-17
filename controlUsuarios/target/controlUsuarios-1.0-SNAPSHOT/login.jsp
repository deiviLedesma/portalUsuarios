<%-- 
    Document   : login
    Created on : 16 nov 2025, 7:16:25 p.m.
    Author     : SDavidLedesma
--%>

<<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
    <head>
        <title>Iniciar Sesión</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                margin: 0;
            }
            .container {
                width: 300px;
                margin: 50px auto;
                padding: 20px;
                border: 1px solid #ddd;
                border-radius: 8px;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }
            .form-group {
                margin-bottom: 15px;
            }
            .error {
                color: red;
                font-weight: bold;
            }
            .submit-btn {
                background-color: #007bff;
                color: white;
                padding: 10px 15px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
            }
        </style>
    </head>
    <body>

        <!-- Incluiremos el header.jspf (que crearemos abajo) -->
        <jsp:include page="WEB-INF/fragments/header.jspf" />

        <div class="container">
            <h2>Login</h2>
            <p class="error">${requestScope.error}</p>

            <!-- Este 'action' llama al Servlet /login -->
            <form action="login" method="POST">
                <div class="form-group">
                    <label for="usuario">Usuario:</label>
                    <input type="text" id="usuario" name="usuario" value="admin" required>
                </div>
                <div class="form-group">
                    <label for="contrasena">Contraseña:</label>
                    <input type="password" id="contrasena" name="contrasena" value="1234" required>
                </div>
                <button type="submit" class="submit-btn">Entrar</button>
            </form>
        </div>

        <jsp:include page="WEB-INF/fragments/footer.jspf" />
    </body>
</html>
