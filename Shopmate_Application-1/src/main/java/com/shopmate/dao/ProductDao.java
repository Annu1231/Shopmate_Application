package com.shopmate.dao;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.shopmate.model.Product;


@Repository  // [optional ]
public interface ProductDao  extends JpaRepository<Product, Integer>{

	
}