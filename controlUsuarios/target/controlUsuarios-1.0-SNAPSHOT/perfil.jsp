<%-- 
    Document   : perfil
    Created on : 16 nov 2025, 7:16:52 p.m.
    Author     : SDavidLedesma
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Mi Perfil</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; }
        .container { width: 500px; margin: 50px auto; padding: 20px; border: 1px solid #ddd; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .welcome { font-size: 24px; color: #333; }
        .message { background-color: #e6f7ff; border: 1px solid #b3e0ff; padding: 10px; border-radius: 5px; margin-top: 15px; }
    </style>
</head>
<body>

    <jsp:include page="WEB-INF/fragments/header.jspf" />

    <div class="container">
        <h2 class="welcome">Bienvenido, ${sessionScope.usuario}</h2>
        <p>Esta es tu página de perfil privada.</p>
        <hr>
        
        <h3>Subir foto de perfil</h3>
        <!-- Este 'action' llama al Servlet /upload -->
        <form action="upload" method="POST" enctype="multipart/form-data">
            <input type="file" name="perfilImg" required>
            <button type="submit">Subir Imagen</button>
        </form>
        
        <p class="message">${requestScope.message}</p>
    </div>

    <jsp:include page="WEB-INF/fragments/footer.jspf" />
</body>
</html>