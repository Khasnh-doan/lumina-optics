package com.kinhmat.model;
import java.io.Serializable;

public class CartItem implements Serializable {
    private int productId,quantity;
    private String productName,productCode;
    private long unitPrice;

    public CartItem(){}
    public CartItem(int productId,String productName,String productCode,long unitPrice,int quantity){
        this.productId=productId; this.productName=productName;
        this.productCode=productCode; this.unitPrice=unitPrice; this.quantity=quantity;
    }
    public int getProductId(){return productId;} public void setProductId(int v){this.productId=v;}
    public int getQuantity(){return quantity;} public void setQuantity(int v){this.quantity=v;}
    public String getProductName(){return productName;} public void setProductName(String v){this.productName=v;}
    public String getProductCode(){return productCode;} public void setProductCode(String v){this.productCode=v;}
    public long getUnitPrice(){return unitPrice;} public void setUnitPrice(long v){this.unitPrice=v;}
    public long getSubtotal(){return (long)quantity*unitPrice;}
}
