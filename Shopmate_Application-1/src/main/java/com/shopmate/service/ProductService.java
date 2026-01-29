package com.shopmate.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.shopmate.dao.ProductDao;
import com.shopmate.model.Product;

@Service
public class ProductService {
	
	@Autowired
	ProductDao productDao;
	List<Product> productList; // new ArrayList();
	
	public ProductService() {
		if (productList == null)
			productList = new ArrayList<>();
	}

	public List<Product> getProducts() {
		return productDao.findAll();
	}
	
	public Product getProductById(int id) {
		return productDao.getById(id);
	}

	public Product addToCart(int id) {
		Product productById = productDao.getById(id);
		
		for (Product p : productList) {
	        if (p.getProductId() == id) {
	            p.setQty(p.getQty() + 1);   // increase quantity
	            return p;
	        }
	    }
		
		productById.setQty(1); //
		productList.add(productById);
		return productById;
	}
	
	public void removeToCart(int productId) {
		
//		Product productById = productDao.getById(productId);
//		productList.remove(productById.equals(productById));
	//	productList.removeIf(p -> p.getProductId() == productId);
		productList.removeIf(product -> product.getProductId().equals((long) productId));
		
	}

	public List<Product> getCartProducts() {
		return productList;
	}
	
	public double getTotalPrice() {
		double totalPrice = 0;
		for (Product product : productList) {
			totalPrice += product.getQty() * product.getPrice();
		}
		return totalPrice;
	}
	
	public double getTotalBill() {
		double totalBill = 0;
		for (Product product : productList) {
			totalBill += product.getQty() * product.getPrice();
		}
		return totalBill;
	}




}
