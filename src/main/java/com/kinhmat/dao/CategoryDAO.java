package com.kinhmat.dao;
import com.kinhmat.model.Category;
import com.kinhmat.util.DBConnection;
import java.sql.*;
import java.util.*;

public class CategoryDAO {
    public List<Category> findAll(){
        List<Category> list=new ArrayList<>();
        try(Connection c=DBConnection.get();PreparedStatement ps=c.prepareStatement("SELECT * FROM categories ORDER BY id");ResultSet rs=ps.executeQuery()){
            while(rs.next()){Category cat=new Category();cat.setId(rs.getInt("id"));cat.setName(rs.getString("name"));cat.setDescription(rs.getString("description"));list.add(cat);}
        }catch(SQLException e){e.printStackTrace();}
        return list;
    }
}
