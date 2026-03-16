/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.techblog.servlet;

import com.techblog.dao.postdao;
import com.techblog.entitis.posts;
import com.techblog.entitis.user;
import com.techblog.helper.connectionprovider;
import com.techblog.helper.helper;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

/**
 *
 * @author pc
 */
@MultipartConfig
public class addpostservlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            
            int cid= Integer.parseInt(request.getParameter("cid"));
            String ptitle=request.getParameter("Ptitle");
            String pcontent=request.getParameter("pcontent");
            String pcode=request.getParameter("pcode");
            Part part=request.getPart("pic");
//            getting currentuser id
            HttpSession s=request.getSession();
            user user=(user)s.getAttribute("currentuser");
            
          //  out.println("your post title is "+ptitle);
          //  out.println(part.getSubmittedFileName());
            
            posts p=new posts(ptitle, pcontent, pcode, part.getSubmittedFileName(), null, cid, user.getId());
            postdao dao=new postdao(connectionprovider.getConnection());
            
            if(dao.savapost(p))
            {
                
                String path=request.getRealPath("/")+"blog_pic"+File.separator+part.getSubmittedFileName();
                helper.savefile(part.getInputStream(), path);
                out.println("done");
                
            }
            else
            {
               out.println("error"); 
            }
        
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
