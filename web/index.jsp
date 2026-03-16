<%-- 
    Document   : index
    Created on : Feb 26, 2026, 10:06:32 PM
    Author     : pc
--%>


<%@page import="com.techblog.helper.connectionprovider"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <!--css-->
       
        <!--css-->
           <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
        <title>JSP Page</title>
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
        <%@include  file="normal_navbar.jsp" %>
       
        <!--banner-->
        <div class="container-fluid p-0 m-0">
            <div class="jumbotron primary-background text-white banner-background">
                <div class="container">
                    <h3 class="display-3">Welcome to Tech Blog</h3>
                
                <p>welcome to technical blog,world of technology
                    A programming language is an engineered language for expressing computer programs
                </p>
                <p>
                    Programming languages have some similarity to natural languages in that they can allow communication of ideas between people. That is, programs are generally human-readable and can express complex ideas. However, the kinds of ideas that programming languages can express are ultimately limited to the domain of computation.
                </p>
                
                <a href="register_page.jsp" class="btn btn-outline-light btn-lg"><samp class="fa fa-user-plus"></samp>start ! its free</a>
                <a href="login_page.jsp" class="btn btn-outline-light btn-lg"><samp class="fa fa-user-circle-o fa-spin"></samp>Login</a>
                </div>
            </div>
             
        </div>
        <!--cards-->
        
        <div class="container">
            
            <div class="row mb-2">
                <div class="col-md-4 blog-item">
                    <div class="card blog-card">
   
                        <div class="card-body">
                        <h5 class="card-title">Java programing</h5>
                        <p class="card-text">Java Programming ek popular object-oriented programming language hai jo web applications, enterprise software aur Android apps banane ke liye use hoti hai. Ye platform-independent language hai jo “Write Once, Run Anywhere” concept par kaam karti hai.</p>
                        <a href="java.jsp" class="btn btn-primary">Read more</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 blog-item">
                    <div class="card blog-card">
   
                        <div class="card-body">
                        <h5 class="card-title">Python Programming</h5>
                        <p class="card-text">Python Programming ek simple aur powerful programming language hai jo web development, data science, automation aur AI/ML projects me widely use hoti hai. Iska syntax easy hone ki wajah se beginners ke liye best mana jata hai.</p>
                        <a href="python.jsp" class="btn btn-primary">Read more</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 blog-item">
                    <div class="card blog-card">
   
                        <div class="card-body">
                        <h5 class="card-title">Web Development</h5>
                        <p class="card-text">Web Development websites aur web applications banane ki process hai. Isme frontend (HTML, CSS, JavaScript) aur backend technologies (Java, Python, PHP, Node.js) ka use karke dynamic websites develop ki jati hain.</p>
                        <a href="web.jsp" class="btn btn-primary">Read more</a>
                        </div>
                    </div>
                </div>
            </div>
            
             <div class="row">
                <div class="col-md-4 blog-item">
                    <div class="card blog-card">
   
                        <div class="card-body">
                        <h5 class="card-title">Database</h5>
                        <p class="card-text">Database ek system hai jisme data ko store, manage aur retrieve kiya jata hai. MySQL, Oracle, PostgreSQL jaise database systems applications ke data ko efficiently handle karne ke liye use hote hain.</p>
                        <a href="database.jsp" class="btn btn-primary">Read more</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 blog-item">
                    <div class="card blog-card">
   
                        <div class="card-body">
                        <h5 class="card-title">Android Development</h5>
                        <p class="card-text">Android Development mobile applications banane ki process hai jo Android operating system par chalti hain. Iske liye Java, Kotlin aur Android Studio jaise tools ka use kiya jata hai.</p>
                        <a href="android.jsp" class="btn btn-primary">Read more</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 blog-item">
                    <div class="card blog-card">
   
                        <div class="card-body">
                        <h5 class="card-title">AI / Machine Learning</h5>
                        <p class="card-text">Artificial Intelligence (AI) aur Machine Learning (ML) technologies computer systems ko data se learn karne aur intelligent decisions lene ki capability deti hain. Ye technology chatbots, recommendation systems aur automation me use hoti hai.</p>
                        <a href="ai.jsp" class="btn btn-primary">Read more</a>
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
            document.getElementById("button").addEventListener("click",function (){
                let value=document.getElementById("search").value.toLowerCase();
                let card=document.querySelectorAll(".blog-card");
                card.forEach(function (card)
                {
                    let text=card.innerText.toLowerCase();
                    let item=card.closest(".blog-item");
                    if(text.includes(value))
                    {
                        item.style.display="blog-item";
                        
                    }
                    else{
                        item.style.display="none";
                    }
                });
            });
            
        </script>
    
    </body>
</html>
