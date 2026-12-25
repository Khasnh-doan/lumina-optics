package com.kinhmat.model;

// ===== User =====
public class User {
    private int id; private String username,password,fullName,email,phone,address,role,createdAt; private int status;
    public int getId(){return id;} public void setId(int id){this.id=id;}
    public String getUsername(){return username;} public void setUsername(String v){this.username=v;}
    public String getPassword(){return password;} public void setPassword(String v){this.password=v;}
    public String getFullName(){return fullName;} public void setFullName(String v){this.fullName=v;}
    public String getEmail(){return email;} public void setEmail(String v){this.email=v;}
    public String getPhone(){return phone;} public void setPhone(String v){this.phone=v;}
    public String getAddress(){return address;} public void setAddress(String v){this.address=v;}
    public String getRole(){return role;} public void setRole(String v){this.role=v;}
    public int getStatus(){return status;} public void setStatus(int v){this.status=v;}
    public String getCreatedAt(){return createdAt;} public void setCreatedAt(String v){this.createdAt=v;}
    public boolean isAdmin(){return "admin".equals(role);}
    public String getInitial(){return fullName!=null&&!fullName.isEmpty()?String.valueOf(fullName.charAt(0)).toUpperCase():"U";}
}
