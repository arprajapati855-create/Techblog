<%-- 
    Document   : python
    Created on : Mar 8, 2026, 9:08:33 AM
    Author     : pc
--%>

<%@page import="java.util.ArrayList"%>
<%@page import="com.techblog.dao.postdao"%>
<%@page import="com.techblog.entitis.categories"%>
<%@page import="com.techblog.helper.connectionprovider"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
         <!--css-->
       
        <!--css-->
           <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
        
         <link href="css/mystyle.css" rel="stylesheet" type="text/css"/>
         <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    
         <style>
             .banner-background
             {
              clip-path: polygon(30% 0%, 70% 0%, 100% 0, 100% 84%, 71% 93%, 28% 91%, 0 95%, 0 0);
             }
             .primary-background
                {
                background: #1e88e5 !important;
                }
         </style>
    </head>
    <body>
         <!--nevbar-->
         <nav class="navbar navbar-expand-lg navbar-dark primary-background">
    <a class="navbar-brand" href="index.jsp"><samp class="fa fa-asterisk"></samp> Tech Blog</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse" id="navbarSupportedContent">
    <ul class="navbar-nav mr-auto">
      <li class="nav-item active">
          <a class="nav-link" href="index.jsp"><samp class="fa fa-coffee"></samp> Home <span class="sr-only">(current)</span></a>
      </li>
     
      <li class="nav-item dropdown">
        <a class="nav-link dropdown-toggle" href="#" role="button" data-toggle="dropdown" aria-expanded="false">
            <samp class="fa fa-toggle-down"></samp>  categories
        </a>
          <div class="dropdown-menu">
        <%  
            postdao d=new postdao(connectionprovider.getConnection());
            ArrayList<categories>  list=d.getallcategorors();
              for(categories c:list) 
              {
          %>
          <a class="dropdown-item" href="#"><%= c.getName() %></a>
          <%
              }
           %>
        
        </div>
      </li>
      <li class="nav-item">
          <a class="nav-link" href="#"><samp class="fa fa-address-card-o"></samp> contact</a>
      </li>
      
      <li class="nav-item">
          <a class="nav-link" href="register_page.jsp"><samp class="fa fa-user-plus"></samp> Sign up</a>
      </li>
    </ul>
    <ul class=" navbar-nav mr-right">
                               
                               <li class="nav-item">
                                   <a class="nav-link" href="login_page.jsp"><samp class="fa fa-user-circle"></samp>Login</a>
                          </li>
                          </ul>
  </div>
</nav>
        <!--end off nevbar-->
        
        
        <div class=" container">
            
            <div class="row my-4">
                
                <div class="col md-8 offset-md-2">
                    <div class="card">
                        <div class=" card-header primary-background text-white">
                            <h4 class=" post-title">Web Development</h4> 
                        </div>
                        
                        <div class=" card-body">
                                                     
                            </div>
                        <div class="col-md-8 post-content">
                            <h2> What is HTML?</h2>
                            <ul class=" post-content">
                                <li>HTML stands for Hyper Text Markup Language</li>
                                <li>HTML is the standard markup language for creating Web pages</li>
                                <li>HTML describes the structure of a Web page</li>
                                <li>HTML consists of a series of elements</li>
                                <li>HTML elements label pieces of content such as "this is a heading", "this is a paragraph", "this is a link", etc.</li>
                            </ul>
                              
                    </div>
                        
                           
                        <div class="col-md-8 post-code">
                            <h2>Example</h2>
                            <pre>
                               <img src="image/Screenshot 2026-03-08 155315.png" class=" img-fluid">
                                <h5>Output</h5>
                               <img src="image/Screenshot 2026-03-08 160015.png" class=" img-fluid">
                            </pre>
                        </div> 
                            <div class="col-md-8 post-content">
                            <h2> What is CSS?</h2>
                            <ul class=" post-content">
                                <li>CSS stands for Cascading Style Sheets</li>
                                <li>CSS describes how HTML elements are to be displayed on screen, paper, or in other media
</li>
                                <li>CSS saves a lot of work. It can control the layout of multiple web pages all at once</li>
                                
                            </ul>
                              
                             </div>
                        <div class="col-md-8 post-code">
                            <h2>CSS Syntax</h2>
                            <pre>
                               <img src="image/Screenshot 2026-03-08 160444.png" class=" img-fluid">
                            
                            </pre>
                       
                            <div  class="col md-8 offset-md-2 mb-2">
                            <a href="index.jsp" class="btn btn-primary ">Back</a>
                            </div>
                        
                    </div>
                </div>
                
            </div>
            
        </div>
        
        
         <!--javascript-->
            <!-- jQuery FIRST -->
                <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>

                <!-- Popper SECOND -->
                <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js"></script>

                <!-- Bootstrap THIRD -->
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js"></script>
      
        <script>
           
        </script>
    </body>
</html>
