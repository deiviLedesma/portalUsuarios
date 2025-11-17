/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.miniapp.controlusuarios;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;

/**
 *
 * @author SDavidLedesma
 */
// Habilitamos la subida de archivos con esta anotación
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
        maxFileSize = 1024 * 1024 * 10, // 10 MB
        maxRequestSize = 1024 * 1024 * 15 // 15 MB
)
public class UploadServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "uploads";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String applicationPath = request.getServletContext().getRealPath("");
        String uploadFilePath = applicationPath + File.separator + UPLOAD_DIR;

        File fileSaveDir = new File(uploadFilePath);
        if (!fileSaveDir.exists()) {
            fileSaveDir.mkdirs();
        }

        String fileName = null;
        String message = null;

        try {
            Part filePart = request.getPart("perfilImg");
            fileName = filePart.getSubmittedFileName();

            filePart.write(uploadFilePath + File.separator + fileName);
            message = "Archivo '" + fileName + "' subido exitosamente.";

        } catch (Exception e) {
            message = "Error al subir el archivo: " + e.getMessage();
        }

        request.setAttribute("message", message);
        request.getRequestDispatcher("perfil.jsp").forward(request, response);
    }
}
