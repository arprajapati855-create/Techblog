<%-- 
    Document   : profile
    Created on : Mar 1, 2026, 9:31:52 PM
    Author     : pc
--%>
<%@page import="com.techblog.entitis.categories"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.techblog.helper.connectionprovider"%>
<%@page import="com.techblog.dao.postdao"%>
<%@page import="com.techblog.entitis.message"%>
<%@page import="com.techblog.entitis.user"%>
<%@page errorPage="error_page.jsp" %>
<%

    user user=(user)session.getAttribute("currentuser");
    if(user==null)
    {
        response.sendRedirect("login_page.jsp");
        
    }
    
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        
         <!--css-->
           <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
     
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
               body
              {
                   background: url(image/bg1.jpg);
                   background-size: cover;
                   background-attachment: fixed;
              }
         </style>
         
        
    </head>
    <body>
        
             
          <!--navbar-->
                            <nav class="navbar navbar-expand-lg navbar-dark primary-background">
                        <a class="navbar-brand" href="index.jsp"><samp class="fa fa-asterisk"></samp> Tech Blog</a>
                      <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                        <span class="navbar-toggler-icon"></span>
                      </button>

                      <div class="collapse navbar-collapse" id="navbarSupportedContent">
                        <ul class="navbar-nav mr-auto">
                          <li class="nav-item active">
                              <a class="nav-link" href="profile.jsp"><samp class="fa fa-coffee"></samp> Learn programming <span class="sr-only">(current)</span></a>
                          </li>

                          <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                <samp class="fa fa-toggle-down"></samp>  categories
                            </a>
                            <div class="dropdown-menu ">
                              <a class="dropdown-item" href="#">Programming language</a>
                              <a class="dropdown-item" href="#">project implemetion</a>
                              <div class="dropdown-divider"></div>
                              <a class="dropdown-item" href="#">data structure</a>
                            </div>
                          </li>
                          <li class="nav-item">
                              <a class="nav-link" href="#"><samp class="fa fa-address-card-o"></samp> contact</a>
                          </li>
                          <li class="nav-item">
                              <a class="nav-link" href="#" data-toggle="modal" data-target="#add-post-modal"><samp class="fa fa-asterisk"></samp> Do post</a>
                          </li>

                        </ul>
                          <ul class=" navbar-nav mr-right">
                               <li class="nav-item">
                                   <a class="nav-link" href="#!" data-toggle="modal" data-target="#exampleModal"><samp class="fa fa-user-circle"></samp> <%= user.getName() %></a>
                          </li>
                               <li class="nav-item">
                              <a class="nav-link" href="logoutservlet"><samp class="fa fa-user-plus"></samp>Logout</a>
                          </li>
                          </ul>
                      </div>
                    </nav>

        
        <!--end off nevbar-->
       
           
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

           <!--main body of the page-->
           
           <main>
               <div class=" container">
                   <div class=" row mt-4">
                       <!--first column-->
                       <div class="col-md-4">
                           <!--categaris-->
                           <div class="list-group">
                               <a href="#" onclick="getposts(0,this)" class="c-link list-group-item list-group-item-action active" aria-current="true">
                              All posts
                            </a>
                               <!--catagoris-->
                               <%  
                                    postdao d=new postdao(connectionprovider.getConnection());
                                    ArrayList<categories>  list1=d.getallcategorors();
                                    for(categories cc:list1)
                                    {    %>
                                    
                                    <a href="#" onclick="getposts(<%= cc.getCid() %>,this)" class="c-link list-group-item list-group-item-action"> <%=  cc.getName() %></a>
                              
                                    <%    }
                                        
                               %>
                     
                       
                          </div>
                       </div>
                       <!--second column-->
                       <div class="col-md-8">
                           <!--post-->
                           <div class=" container text-center" id="loader">
                               <i class=" fa fa-refresh fa-4x fa-spin"></i>
                               <h3 class="mt-2">Loading...</h3>
                           </div>
                           <div class=" container" id="post-container">
                               
                           </div>
                       </div>
                       
                   </div>
                   
               </div> 
           </main>
           
            <!--end main body of the page-->     

        <!--startup modal-->
        
                <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel"aria-hidden="true">
                  <div class="modal-dialog">
                    <div class="modal-content">
                      <div class="modal-header primary-background text-white text-center">
                          <h5 class="modal-title" id="exampleModalLabel"> TechBlog</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                          <span aria-hidden="true">&times;</span>
                        </button>
                      </div>
                      <div class="modal-body">
                          
                          <div class=" container text-center">
                              <img src="pisk/<%= user.getProfile() %>" class=" img-fluid" style=" width: 150px; height: 150px; border-radius:50%; max-width: 150px; object-fit: cover;" >
                              <br>
                              
                             <h5 class="modal-title mt-3" id="exampleModalLabel"> <%= user.getName() %> </h5> 
                             
                             <!--details-->
                             <div id="profile">
                             <table class="table">
                                <tbody>
                                  <tr>
                                    <th scope="row">ID : </th>
                                    <td> <%= user.getId() %> </td>
                                   
                                  </tr>
                                  <tr>
                                    <th scope="row">Email : </th>
                                    <td> <%= user.getEmail() %> </td>
                                   
                                  </tr>
                                  <tr>
                                    <th scope="row">gender : </th>
                                    <td> <%= user.getGender() %> </td>
                                    
                                  </tr>
                                  <tr>
                                    <th scope="row">Status : </th>
                                    <td> <%= user.getAbout() %> </td>
                                    
                                  </tr>
                                  <tr>
                                    <th scope="row">Registerd on : </th>
                                    <td> <%= user.getDatetime().toString() %> </td>
                                    
                                  </tr>
                                </tbody>
                              </table>
                             </div>
                          
                                    
                          <!--profile edit-->
                          
                          <div id="profile-edit" style="display: none;">
                              
                              <h3 class=" mt-2">Please Edit carefully</h3>
                              <form action="editservlet" method="post" enctype="multipart/form-data">
                                  <table class=" table">
                                       <tr>
                                        <th scope="row">ID : </th>
                                        <td> <%= user.getId() %> </td>

                                      </tr>
                                      
                                      <tr>
                                        <th scope="row">Name : </th>
                                        <td> <input type="text" class=" form-control" name="name" value="<%= user.getName() %>">  </td>

                                      </tr>
                                      <tr>
                                        <th scope="row">Email : </th>
                                        <td> <input type="email" class=" form-control" name="email" value="<%= user.getEmail() %>">  </td>
                                      </tr>
                                      
                                      <tr>
                                        <th scope="row">Password : </th>
                                        <td> <input type="password" class=" form-control" name="password" value="<%= user.getPassword() %>">  </td>

                                      </tr>
                                     
                                      <tr>
                                        <th scope="row">gender : </th>
                                        <td> <%= user.getGender().toUpperCase() %> </td>
                                     </tr>
                                     <tr>
                                    <th scope="row">About : </th>
                                    <td> <textarea rows="3" class=" form-control" name="about"><%= user.getAbout() %>
                                        </textarea> </td>
                                    
                                  </tr>
                                    <tr>
                                    <th scope="row">new Profile: </th>
                                    <td> 
                                        <input type="file" name="img" class=" form-control">
                                    </td>
                                    </tr>
                                    
                                  </table>
                                        <div class=" container">
                                            <button type="submit" class="btn btn-outline-primary">Save</button>
                                        </div>
                              </form>
                              
                          </div>       
                          </div>   
                      </div>
                      <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                        <button id="edit" type="button" class="btn btn-primary">EDIT</button>
                      </div>
                    </div>
                  </div>
                </div>
        
        <!--end modal-->
        
        <!--add post modal-->
                          
                   

                        <!-- Modal -->
                    <div class="modal fade" id="add-post-modal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                      <div class="modal-dialog">
                        <div class="modal-content">
                          <div class="modal-header">
                            <h5 class="modal-title" id="exampleModalLabel">Provaid the post details...</h5>
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                              <span aria-hidden="true">&times;</span>
                            </button>
                          </div>
                          <div class="modal-body">
                            
                              <form id="add-post-form" action="addpostservlet" method="post" enctype="multipart/form-data">
                                 
                                  <div class=" form-group">
                                      
                                      <select class=" form-control" name="cid">
                                      
                                          <option selected disabled>----select Category---</option>
                                          
                                          <%
                                              postdao postd=new postdao(connectionprovider.getConnection());
                                              ArrayList<categories>list=postd.getallcategorors();
                                              for(categories c:list)
                                              {
                                                %>  
                                                <option value="<%= c.getCid() %>"> <%= c.getName() %></option>
                                                 
                                                <%
                                              }
                                          %>
                                     
                                      
                                  </select>
                                      
                                  </div>
                                  
                                  <div class="form-group">
                                      <input  name="Ptitle"type="text" placeholder="Enter post Title" class="form-control"/>
                                  </div>
                                  <div class=" form-group">
                                      <textarea name="pcontent" class=" form-control" style="height: 150px;" placeholder="Enter your content"></textarea>
                                  </div>
                                  <div class=" form-group">
                                      <textarea name="pcode" class=" form-control" style="height: 150px;" placeholder="Enter your program (If any)"></textarea>
                                  </div>
                                  <div class=" form-group">
                                      <label>Select your image</label><br>
                                      <input type="file" name="pic"/>
                                  </div>
                                  <div class="container text-center">
                                     <button type="submit" class="btn btn-outline-primary">Post</button>
                                  </div>
                              </form>
                              
                          </div>
                         
                        </div>
                      </div>
                    </div>
        <!--end post modal-->
        
        
             <!--javascript-->
            <!-- jQuery FIRST -->
                <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>

                <!-- Popper SECOND -->
                <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js"></script>

                <!-- Bootstrap THIRD -->
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js"></script>


                  <script>
                      $(document).ready(function (){
                          
                          let editstatus=false;
                          
                          $('#edit').click(function (){                                    
                             if(editstatus==false)
                             {
                                  $('#profile').hide();
                                  $('#profile-edit').show();
                                  editstatus=true;
                                  
                                  $(this).text("Back")
                             }
                             else
                             {
                                  $('#profile').show();
                                  $('#profile-edit').hide();
                                  editstatus=false;
                             }
                          });
                      });
                      
                  </script>
                  <!--now addpost js-->
                  <script>
                      $(document).ready(function (e){
                        
                        $("#add-post-form").on("submit",function (event){
                            //this code gets called when form is submited...
                            event.preventDefault();
                            console.log("you have click on submit...")
                            
                            let form=new FormData(this);
                            
                            //now requesting to server...
                            $.ajax({
                                    url:"addpostservlet",
                                    type: 'post',
                                    data: form,
                                    
                                    success: function (data,textstatus, jqXHR)
                                    {
                                        console.log(data);
                                        if(data.trim()=='done')
                                        {
                                            swal("Good job!", "seved successfully", "success");
                                           
                                            $("#add-post-modal").modal("hide");
                                        }
                                        else
                                        {
                                            swal("Error!!", "something went wrong try again...", "error");
                                        }
                                    },
                                    error: function (jqXHR, textstatus, errorThrown)
                                    {
                                         swal("Error!!", "something went wrong try again...", "error");
                                    },
                                    processData: false,
                                    contentType: false
                            });
                        });
                      });
                      
                  </script>
                  <!--loding post using ajax-->
                  <script>
                      function getposts(catid,temp)
                      {
                          $("#loader").show();
                          $("#post-container").hide();
                          
                          $(".c-link").removeClass('active')
                          
                          $.ajax({
                              url: "load_posts.jsp",
                              type:"post",
                              data:{cid:catid},
                              success: function (data, textstatus, jqXHR)
                              {
                                  console.log(data)
                                  $("#loader").hide();
                                  $('#post-container').show();
                                  $('#post-container').html(data);
                                  $(temp).addClass('active');
                              }
                          })
                      
                      }
                      $(document).ready(function (e){
                          let ref=$('.c-link')[0]
                        getposts(0,ref)
                      })
                      
                  </script>
   </body>
</html>
