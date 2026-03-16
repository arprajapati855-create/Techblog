/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.techblog.dao;

/**
 *
 * @author pc
 */
import com.techblog.entitis.categories;
import com.techblog.entitis.posts;
import java.sql.*;
import java.util.ArrayList;
import static java.util.Collections.list;
import java.util.List;
public class postdao {
    Connection con;

    public postdao(Connection con) {
        this.con = con;
    }
    public ArrayList<categories> getallcategorors()
    {
        ArrayList<categories> list=new ArrayList<>();
        
        try {
            
            String q="select * from categories";
            Statement st=con.createStatement();
            ResultSet set=st.executeQuery(q);
            
            while(set.next())
            {
               int cid=set.getInt("cid");
               String name=set.getString("name");
               String description=set.getString("description");
               
               categories c=new categories(cid,name,description);
               list.add(c);
            }
                   
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return list; 
    }
    public boolean savapost(posts p)
    {
      boolean f=false;
      
        try {
            
            String q="insert into posts(ptitel,pcontent,pcode,ppic,catid,uid) values(?,?,?,?,?,?)";
            PreparedStatement pstmt=con.prepareStatement(q);
            
            pstmt.setString(1, p.getPtitel());
            pstmt.setString(2, p.getPcontent());
            pstmt.setString(3, p.getPcode());
            pstmt.setString(4, p.getPpic());
            pstmt.setInt(5, p.getCatid());
            pstmt.setInt(6, p.getUid());
            
            pstmt.executeUpdate();
            f=true;
            
        } catch (Exception e) {
            e.printStackTrace();
        }
      
      return f;
    }
//        get all the post
    public List<posts> getAllposts()
    {
      List<posts> list=new ArrayList<>();
      
//      featch all the post
        try {
            
           PreparedStatement p=con.prepareStatement("select * from posts order by pid desc");
           ResultSet set=p.executeQuery();
           
           while(set.next())
           {
               
               int pid=set.getInt("pid");
               String ptitel=set.getString("ptitel");
               String pcontent=set.getString("pcontent");
               String pcode=set.getString("pcode");
               String ppic=set.getString("ppic");
               Timestamp date=set.getTimestamp("pdate");
               int catid=set.getInt("catid");
               int uid=set.getInt("uid");
               posts post=new posts( pid, ptitel, pcontent, pcode, ppic, date, catid, uid);
               
               list.add(post);
               
               
           }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
      return list;
              
    }
    public List<posts> getpostBycatid(int catid)
    {
        List<posts> list=new ArrayList<>();
//      featch all  post by id
         try {
            
           PreparedStatement p=con.prepareStatement("select * from posts where catid=?");
           p.setInt(1, catid);
           ResultSet set=p.executeQuery();
           
           while(set.next())
           {
               
               int pid=set.getInt("pid");
               String ptitel=set.getString("ptitel");
               String pcontent=set.getString("pcontent");
               String pcode=set.getString("pcode");
               String ppic=set.getString("ppic");
               Timestamp date=set.getTimestamp("pdate");
               
               int uid=set.getInt("uid");
               posts post=new posts( pid, ptitel, pcontent, pcode, ppic, date, catid, uid);
               
               list.add(post);
               
               
           }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
      return list; 
    }
    public posts getpostbypostid(int postid)
    {
        posts post=null;
        String q="select * from posts where pid=?";
        
        try {
             PreparedStatement p=this.con.prepareStatement(q);
            p.setInt(1, postid);
            
            ResultSet set = p.executeQuery();
            if(set.next())
            {
                
                 int pid=set.getInt("pid");
               String ptitel=set.getString("ptitel");
               String pcontent=set.getString("pcontent");
               String pcode=set.getString("pcode");
               String ppic=set.getString("ppic");
               Timestamp date=set.getTimestamp("pdate");
               int catid=set.getInt("catid");
               int uid=set.getInt("uid");
               post=new posts( pid, ptitel, pcontent, pcode, ppic, date, catid, uid);
               
//                 post = new posts();
                
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return post;
    }
}
