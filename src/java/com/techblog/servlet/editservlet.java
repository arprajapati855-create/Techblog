/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.techblog.servlet;

import com.techblog.dao.userdao;
import com.techblog.entitis.message;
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
public class editservlet extends HttpServlet {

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
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet editservlet</title>");            
            out.println("</head>");
            out.println("<body>");
            
            //fatch all data
            String name=request.getParameter("name");
            String email=request.getParameter("email");
            String password=request.getParameter("password");
            String about=request.getParameter("about");
            
            Part part=request.getPart("img");
            String imgname=part.getSubmittedFileName();
            
            //get the user form the seesoin
            
            HttpSession s=request.getSession();
            user user=(user)s.getAttribute("currentuser");
            
            user.setName(name);
            user.setEmail(email);
            user.setPassword(password);
            user.setAbout(about);
            String oldfile=user.getProfile();
            user.setProfile(imgname);
            
           //update database..
            userdao userdao=new userdao(connectionprovider.getConnection());
            boolean ans=userdao.updateuser(user);
            if(ans)
            {
           
                String path=request.getRealPath("/")+"pisk"+File.separator+user.getProfile();
                
//                delete ..
                String pathold=request.getRealPath("/")+"pisk"+File.separator+oldfile;
                if(!oldfile.equals("default.png"))
                {
                    helper.deletefile(pathold);
                }
               
                  if(helper.savefile(part.getInputStream(), path))
                  {
                           out.println(" profile updated...");
                           message msg=new message("profile Details updated...", "success","alert-success");
                           s.setAttribute("msg", msg);
                  }
               
                
            }
            else{
                out.println("not updated..");
                message msg=new message("Somethig went wrong...", "error","alert-danger");
                s.setAttribute("msg", msg);
            }
            
            response.sendRedirect("profile.jsp");
            
            
            out.println("</body>");
            out.println("</html>");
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
