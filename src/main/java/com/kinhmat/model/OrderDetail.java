package com.kinhmat.model;
public class OrderDetail {
    private int id,orderId,productId,quantity;
    private String productName,productCode,productImage;
    private long unitPrice;
    public int getId(){return id;} public void setId(int v){this.id=v;}
    public int getOrderId(){return orderId;} public void setOrderId(int v){this.orderId=v;}
    public int getProductId(){return productId;} public void setProductId(int v){this.productId=v;}
    public String getProductName(){return productName;} public void setProductName(String v){this.productName=v;}
    public String getProductCode(){return productCode;} public void setProductCode(String v){this.productCode=v;}
    public String getProductImage(){return productImage;} public void setProductImage(String v){this.productImage=v;}
    public int getQuantity(){return quantity;} public void setQuantity(int v){this.quantity=v;}
    public long getUnitPrice(){return unitPrice;} public void setUnitPrice(long v){this.unitPrice=v;}
    public long getSubtotal(){return (long)quantity*unitPrice;}
}
