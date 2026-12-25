package com.kinhmat.model;
public class Product {
    private int id,categoryId,quantity,status;
    private String code,name,categoryName,brand,degree,description,image,createdAt;
    private long priceImport,priceSell;

    public int getId(){return id;} public void setId(int v){this.id=v;}
    public String getCode(){return code;} public void setCode(String v){this.code=v;}
    public String getName(){return name;} public void setName(String v){this.name=v;}
    public int getCategoryId(){return categoryId;} public void setCategoryId(int v){this.categoryId=v;}
    public String getCategoryName(){return categoryName;} public void setCategoryName(String v){this.categoryName=v;}
    public String getBrand(){return brand;} public void setBrand(String v){this.brand=v;}
    public String getDegree(){return degree;} public void setDegree(String v){this.degree=v;}
    public long getPriceImport(){return priceImport;} public void setPriceImport(long v){this.priceImport=v;}
    public long getPriceSell(){return priceSell;} public void setPriceSell(long v){this.priceSell=v;}
    public int getQuantity(){return quantity;} public void setQuantity(int v){this.quantity=v;}
    public String getDescription(){return description;} public void setDescription(String v){this.description=v;}
    public String getImage(){return image;} public void setImage(String v){this.image=v;}
    private int salePercent;
    private String saleEnd;

    public int getStatus(){return status;} public void setStatus(int v){this.status=v;}
    public String getCreatedAt(){return createdAt;} public void setCreatedAt(String v){this.createdAt=v;}
    public int getSalePercent(){return salePercent;} public void setSalePercent(int v){this.salePercent=v;}
    public String getSaleEnd(){return saleEnd;} public void setSaleEnd(String v){this.saleEnd=v;}
    public long getSalePrice(){
        if(salePercent<=0) return priceSell;
        return priceSell*(100-salePercent)/100;
    }
    public boolean isOnSale(){
        if(salePercent<=0) return false;
        if(saleEnd==null||saleEnd.isBlank()) return true;
        try{
            String clean = saleEnd;
            if(clean.contains(".")) clean = clean.substring(0, clean.indexOf('.'));
            java.time.LocalDateTime end=java.time.LocalDateTime.parse(clean.replace(" ","T"));
            return java.time.LocalDateTime.now().isBefore(end);
        }catch(Exception e){return true;}
    }
    public String getStockLabel(){
        if(quantity==0) return "Hết hàng";
        if(quantity<5)  return "Sắp hết";
        return "Còn hàng";
    }
    public String getStockClass(){
        if(quantity==0) return "badge-danger";
        if(quantity<5)  return "badge-warning";
        return "badge-success";
    }
}
