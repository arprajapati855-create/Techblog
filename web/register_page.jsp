<%-- 
    Document   : register_page
    Created on : Feb 28, 2026, 8:37:30 PM
    Author     : pc
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register Page</title>
        
       <!--css-->
           <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
        <title>JSP Page</title>
         <link href="css/mystyle.css" rel="stylesheet" type="text/css"/>
         <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
         <!--<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">-->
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
        
        <%@include file="normal_navbar.jsp" %>
        
        <main class="primary-background banner-background" style=" padding-bottom: 90px;">
            <div class="container">
                <div class="col-md-6 offset-md-3">
                   
                    <div class="card">
                        
                        <div class="card-header text-center primary-background text-white">
                            <samp class="fa fa-3x fa-user-circle"></samp> 
                            <br>
                            Register here
                        </div>  
                        <div class="card-body">
                          
                            <form id="reg" action="registerservlet" method="POST">
                                     <div class="form-group">
                                      <label for="user_name">User name</label>
                                      <input  name="name" type="text" class="form-control" id="user_name" aria-describedby="enter name">
                                    </div>
                                
                                    <div class="form-group">
                                      <label for="exampleInputEmail1">Email address</label>
                                      <input name="email" type="email" class="form-control" id="email" aria-describedby="emailHelp">
                                      <small id="emailHelp" class="form-text text-muted">We'll never share your email with anyone else.</small>
                                    </div>
                                
                                
                                    <div class="form-group">
                                      <label for="exampleInputPassword1">Password</label>
                                      <input name="pass" type="password" class="form-control" id="exampleInputPassword1">
                                    </div>
                                
                                     <div class="form-group">
                                      <label for="gender">select Gender</label>
                                      <br>
                                      <input type="radio"id="genderm" name="gender" value="male">Male
                                      <input type="radio"id="genderf" name="gender" value="female">FeMale
                                     
                                    </div>
                                
                                <div class="form-group">
                                    <textarea name="about" class="form-control" id=""  rows="5" placeholder="enter something about yourself"></textarea>
                                </div>
                                
                                    <div class="form-group form-check">
                                        <input  name="check" type="checkbox" class="form-check-input" id="exampleCheck1">
                                      <label class="form-check-label" for="exampleCheck1">agree terms and condition</label>
                                    </div>
                                <br>
                                <div class="container text-center" id="loader" style=" display:  none">
                                    <span class="fa fa-refresh fa-spin fa-3x"></span>
                                    <h4>please wait..</h4>
                                
                                </div>
                                
                                    <button id="submit-btn" type="submit" class="btn btn-primary">Submit</button>
                            </form>
                            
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
      

<script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.2/sweetalert.min.js"></script>
<script>
            $(function() {
                console.log("loded...");
                
                $('#reg').on('submit',function(event){
                    
                    event.preventDefault();
                    
                    let form=new FormData(this);
                    
                    $("#submit-btn").hide();
                    $("loader").show();
                    
                    //send register servlet.
                    $.ajax({
                        url: "registerservlet",
                        type: 'POST',
                        data: form,
                        
                        success: function (data, textstatus, jqXHR){
                            console.log(data);
                             $("#submit-btn").show();
                             $("loader").hide();
                             if(data.trim()=='done')
                             {
                             swal("Registered succes.. We  are going to redairect to login page")
                                .then((value) => {
                                window.location="login_page.jsp"
                                });
                            }
                            else
                            {
                                swal(data);
                            }
                        },
                        error: function (jqXHR, textstatus, errorThrown){
                             $("#submit-btn").show();
                             $("loader").hide();
                          swal("something went wrong..try again");
                           
                        },
                        processData: false,
                        contentType: false                       
                    });                       
                });
            });
            
        </script>
    </body>
</html>
