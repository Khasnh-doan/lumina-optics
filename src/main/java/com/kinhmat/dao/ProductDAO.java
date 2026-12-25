package com.kinhmat.dao;
import com.kinhmat.model.Product;
import com.kinhmat.util.DBConnection;
import java.sql.*;
import java.util.*;

public class ProductDAO {

    private Product map(ResultSet rs) throws SQLException {
        Product p = new Product();
        p.setId(rs.getInt("id")); p.setCode(rs.getString("code")); p.setName(rs.getString("name"));
        p.setCategoryId(rs.getInt("category_id")); p.setBrand(rs.getString("brand"));
        p.setDegree(rs.getString("degree")); p.setPriceImport(rs.getLong("price_import"));
        p.setPriceSell(rs.getLong("price_sell")); p.setQuantity(rs.getInt("quantity"));
        p.setDescription(rs.getString("description")); p.setImage(rs.getString("image"));
        p.setStatus(rs.getInt("status")); p.setCreatedAt(rs.getString("created_at"));
        p.setSalePercent(rs.getInt("sale_percent"));
        try{p.setSaleEnd(rs.getString("sale_end"));}catch(SQLException ignored){}
        try{p.setCategoryName(rs.getString("cat_name"));}catch(SQLException ignored){}
        return p;
    }

    public List<Product> findAll(){
        return query("SELECT p.*,c.name cat_name FROM products p LEFT JOIN categories c ON p.category_id=c.id ORDER BY p.id DESC", ps->{});
    }

    public List<Product> search(String kw, int catId, int statusFilter){
        List<String> conds = new ArrayList<>();
        if(kw!=null&&!kw.isBlank()) conds.add("(p.name LIKE ? OR p.code LIKE ? OR p.brand LIKE ?)");
        if(catId>0) conds.add("p.category_id=?");
        if(statusFilter>=0) conds.add("p.status=?");
        String sql="SELECT p.*,c.name cat_name FROM products p LEFT JOIN categories c ON p.category_id=c.id"
            +(conds.isEmpty()?"":" WHERE "+String.join(" AND ",conds))+" ORDER BY p.id DESC";
        return query(sql, ps->{
            int i=1;
            if(kw!=null&&!kw.isBlank()){String w="%"+kw+"%";ps.setString(i++,w);ps.setString(i++,w);ps.setString(i++,w);}
            if(catId>0) ps.setInt(i++,catId);
            if(statusFilter>=0) ps.setInt(i,statusFilter);
        });
    }

    public Product findById(int id){
        List<Product> r=query("SELECT p.*,c.name cat_name FROM products p LEFT JOIN categories c ON p.category_id=c.id WHERE p.id=?",ps->ps.setInt(1,id));
        return r.isEmpty()?null:r.get(0);
    }

    public boolean insert(Product p){
        String sql="INSERT INTO products(code,name,category_id,brand,degree,price_import,price_sell,quantity,description,image,status,sale_percent,sale_end) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)";
        try(Connection c=DBConnection.get(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setString(1,p.getCode()); ps.setString(2,p.getName()); ps.setInt(3,p.getCategoryId());
            ps.setString(4,p.getBrand()); ps.setString(5,p.getDegree());
            ps.setLong(6,p.getPriceImport()); ps.setLong(7,p.getPriceSell());
            ps.setInt(8,p.getQuantity()); ps.setString(9,p.getDescription());
            ps.setString(10,p.getImage()); ps.setInt(11,p.getStatus());
            ps.setInt(12,p.getSalePercent());
            if(p.getSaleEnd()!=null&&!p.getSaleEnd().isBlank()) ps.setString(13,p.getSaleEnd()); else ps.setNull(13,java.sql.Types.TIMESTAMP);
            return ps.executeUpdate()>0;
        }catch(SQLException e){e.printStackTrace();return false;}
    }

    public boolean update(Product p){
        String sql="UPDATE products SET code=?,name=?,category_id=?,brand=?,degree=?,price_import=?,price_sell=?,quantity=?,description=?,image=?,status=?,sale_percent=?,sale_end=? WHERE id=?";
        try(Connection c=DBConnection.get(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setString(1,p.getCode()); ps.setString(2,p.getName()); ps.setInt(3,p.getCategoryId());
            ps.setString(4,p.getBrand()); ps.setString(5,p.getDegree());
            ps.setLong(6,p.getPriceImport()); ps.setLong(7,p.getPriceSell());
            ps.setInt(8,p.getQuantity()); ps.setString(9,p.getDescription());
            ps.setString(10,p.getImage()); ps.setInt(11,p.getStatus());
            ps.setInt(12,p.getSalePercent());
            if(p.getSaleEnd()!=null&&!p.getSaleEnd().isBlank()) ps.setString(13,p.getSaleEnd()); else ps.setNull(13,java.sql.Types.TIMESTAMP);
            ps.setInt(14,p.getId());
            return ps.executeUpdate()>0;
        }catch(SQLException e){e.printStackTrace();return false;}
    }

    public boolean delete(int id){
        try(Connection c=DBConnection.get();PreparedStatement ps=c.prepareStatement("DELETE FROM products WHERE id=?")){
            ps.setInt(1,id); return ps.executeUpdate()>0;
        }catch(SQLException e){e.printStackTrace();return false;}
    }

    public int count(String field, String condition){
        String sql="SELECT COUNT(*) FROM products"+(condition==null||condition.isBlank()?"":" WHERE "+condition);
        try(Connection c=DBConnection.get();PreparedStatement ps=c.prepareStatement(sql);ResultSet rs=ps.executeQuery()){
            if(rs.next()) return rs.getInt(1);
        }catch(SQLException e){e.printStackTrace();}
        return 0;
    }

    public List<Product> findOnSale(){
        return query("SELECT p.*,c.name cat_name FROM products p LEFT JOIN categories c ON p.category_id=c.id WHERE p.status=1 AND p.sale_percent>0 AND (p.sale_end IS NULL OR p.sale_end>NOW()) ORDER BY p.sale_percent DESC LIMIT 8", ps->{});
    }

    public List<Product> findBySaleFilter(String kw, int catId, int statusFilter, int saleFilter){
        List<String> conds = new ArrayList<>();
        if(kw!=null&&!kw.isBlank()) conds.add("(p.name LIKE ? OR p.code LIKE ? OR p.brand LIKE ?)");
        if(catId>0) conds.add("p.category_id=?");
        if(statusFilter>=0) conds.add("p.status=?");
        if(saleFilter==1) conds.add("p.sale_percent>0 AND (p.sale_end IS NULL OR p.sale_end>NOW())");
        String sql="SELECT p.*,c.name cat_name FROM products p LEFT JOIN categories c ON p.category_id=c.id"
            +(conds.isEmpty()?"":" WHERE "+String.join(" AND ",conds))+" ORDER BY p.id DESC";
        return query(sql, ps->{
            int i=1;
            if(kw!=null&&!kw.isBlank()){String w="%"+kw+"%";ps.setString(i++,w);ps.setString(i++,w);ps.setString(i++,w);}
            if(catId>0) ps.setInt(i++,catId);
            if(statusFilter>=0) ps.setInt(i,statusFilter);
        });
    }

    // Functional helper
    @FunctionalInterface interface ParamSetter{ void set(PreparedStatement ps) throws SQLException; }
    private List<Product> query(String sql, ParamSetter setter){
        List<Product> list=new ArrayList<>();
        try(Connection c=DBConnection.get();PreparedStatement ps=c.prepareStatement(sql)){
            setter.set(ps);
            try(ResultSet rs=ps.executeQuery()){while(rs.next())list.add(map(rs));}
        }catch(SQLException e){e.printStackTrace();}
        return list;
    }
}
