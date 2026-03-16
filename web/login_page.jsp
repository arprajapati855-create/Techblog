<%-- 
    Document   : login_page
    Created on : Feb 28, 2026, 7:58:45 PM
    Author     : pc
--%>

<%@page import="com.techblog.entitis.message"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Page</title>
        
        <!--css-->
           <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
        <title>JSP Page</title>
         <link href="css/mystyle.css" rel="stylesheet" type="text/css"/>
         <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
        
         <style>
             .banner-background
             {
              /*clip-path: polygon(30% 0%, 70% 0%, 100% 0, 100% 84%, 71% 93%, 28% 91%, 0 95%, 0 0);*/
            /*clip-path: polygon(50% 0%, 100% 0, 100% 78%, 75% 94%, 22% 94%, 0 100%, 0 0);*/
            clip-path: polygon(50% 0%, 100% 0, 100% 86%, 67% 95%, 23% 96%, 0 100%, 0 0);
             }
             .primary-background
              {
                background: #1e88e5 !important;
              }
         </style>
         
    </head>
    <body>
        <!--nevbar-->
        <%@include file="normal_navbar.jsp" %>
        
        
        <main class="d-flex align-items-center primary-background banner-background" style="height:70vh">
            <div class="container">
                <div class="row">
                    <div class="col-md-4 offset-md-4">
                        
                        <div class="card">
                            <div class="card-header primary-background text-white text-center">
                                <samp class="fa fa-user-plus fa-3x"></samp>
                                <br>
                                <p> Login here</p>
                                
                            </div>
                            
                            <%
                                message m=(message)session.getAttribute("msg");
                                if(m!=null)
                                {  %>
                                <div class="alert <%= m.getCssclass() %>" role="alert">
                                    <%= m.getContent() %>
                                </div>
                                
                                 <%   
                                     session.removeAttribute("msg");
                                }
                            %>

                            
                             <div class="card-body">
                                
                                 <form action="loginservlet" method="post">
                                        <div class="form-group">
                                         <label for="exampleInputEmail1">Email address</label>
                                         <input name="email" required type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp">
                                            <small id="emailHelp" class="form-text text-muted">We'll never share your email with anyone else.</small>
                                            </div>
                                            <div class="form-group">
                                            <label for="exampleInputPassword1">Password</label>
                                            <input name="password" required type="password" class="form-control" id="exampleInputPassword1">
                                            </div>
                                            
                                     <div class=" container text-center">
                                          <button  type="submit" class="btn btn-primary">Submit</button>
                                     </div>
                                    </form>
                                
                            </div>
                            
                            
                        </div>
                        
                    </div>
                </div>
            </div>
            
        </main>
        
        
         <!--javascript-->
            <!-- jQuery FIRST -->
<script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>

<!-- Popper SECOND -->
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js"></script>

<!-- Bootstrap THIRD -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js"></script>
      

    </body>
</html>
