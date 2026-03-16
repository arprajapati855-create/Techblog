
<%@page import="com.techblog.entitis.user"%>
<%@page import="com.techblog.dao.likedao"%>
<%@page import="java.util.List"%>
<%@page import="com.techblog.entitis.posts"%>
<%@page import="com.techblog.helper.connectionprovider"%>
<%@page import="com.techblog.dao.postdao"%>

<div class=" row">
    
<% 
    
    user uu=(user)session.getAttribute("currentuser");
    Thread.sleep(800);
    postdao d=new postdao(connectionprovider.getConnection());
    int cid=Integer.parseInt(request.getParameter("cid"));
    List<posts> post=null;
    if(cid==0)
    {
           post=d.getAllposts();
    }
    else
    {
       post=d.getpostBycatid(cid);
    }
    if(post.size()==0)
    {
        out.println("<h3 class='display-3 text-center'>No posts in this category...</h3>");
        return;
    }
    for(posts p:post)
    {
        %>
        
        <div class="col-md-6 mt-2">
            <img src="blog_pic/<%= p.getPpic() %>" class="card-img-top" alt=" card image cap">
            <div class="card">
                <div class="card-body">
                    <b> <%= p.getPtitel() %> </b>
                    <p> <%= p.getPcontent() %> </p>
                    <!--<pre> <%= p.getPcode() %> </pre>-->
                    
                </div>
                    <div class="card-footer primary-background text-center">
                         <% 
                            likedao ld=new likedao(connectionprovider.getConnection());
                            %>
                            <a href="#!" onclick="dolike(<%= p.getPid() %>,<%= uu.getId() %>)" class="btn btn-outline-light btn-sm"><i class="fa fa-thumbs-o-up"></i> <samp class="like-counter"><%= ld.countlikeonpost(p.getPid()) %></samp></a>
                        <a href="show_blog.jsp?post_id=<%= p.getPid() %>" class="btn btn-outline-light btn-sm" >Red more</a>
                        
                        <a href="#!" class="btn btn-outline-light btn-sm" ><i class="fa fa-commenting-o"></i> <samp>20</samp></a>
                    </div>
            </div>
        </div>   
        
        <%
    }

%>
</div>
      <!-- jQuery FIRST -->
        <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>

            <!-- Popper SECOND -->
            <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js"></script>

                <!-- Bootstrap THIRD -->
            <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js"></script>
                  <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.2/sweetalert.min.js"></script>
                 
                  <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.2/sweetalert.min.js"></script>
                  <script src="js/myjs.js"></script>
                  <script>