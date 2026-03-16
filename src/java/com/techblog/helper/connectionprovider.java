/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.techblog.helper;
import java.sql.*;
/**
 *
 * @author pc
 */
public class connectionprovider {
    private static Connection con;

    public static  Connection getConnection() {
        try {
            if(con==null)
            {
                //driver...
                Class.forName("com.mysql.cj.jdbc.Driver");
                
                //create connection...
                con=DriverManager.getConnection("jdbc:mysql://localhost:3306/techblog", "root", "jerry");
                
            }
        } catch (Exception e) {
            System.out.println(e);
        }
        
        
    return con;
    }

}
