package com.shopmate.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.shopmate.model.Product;
import com.shopmate.service.ProductService;

import jakarta.servlet.http.HttpSession;

@Controller
public class ProductController {

	@Autowired
	ProductService productService;

	@GetMapping("/products")
	public String getProducts(Model model ) {
		
		List<Product> products = productService.getProducts();
		model.addAttribute("products", products);
		return "allProductsDetails";
	}

	@GetMapping("/shop-products")
	public String shopProduct(Model model, HttpSession session) {
		if (session.getAttribute("userId") == null) {
			model.addAttribute("msg", "Please Login to access the shop");
			return "login";
		}
		List<Product> products = productService.getProducts();
		model.addAttribute("products", products);
		return "shop";
	}

	@GetMapping("/cart-products")
	public String cartProducts(Model model, HttpSession session) {

		if (session.getAttribute("userId") == null) {
			model.addAttribute("msg", "Please Login to access Cart");
			return "login";
		}
		List<Product> cartProducts = productService.getCartProducts();
		model.addAttribute("cartProducts", cartProducts);
		model.addAttribute("totalPrice", productService.getTotalPrice());
		return "cart";
	}

	@PostMapping("/add-to-cart/{productId}")
	public String addToCart(@PathVariable int productId, Model model, HttpSession session) {
		if (session.getAttribute("userId") == null) {
			model.addAttribute("msg", "Please Login to add items to cart");
			return "login";
		}
		Product product = productService.addToCart(productId);
		System.err.println(" add-to-cart Prod >> " + product);
		model.addAttribute("msg", product.getProductName() + " : added to cart successful...");

		List<Product> products = productService.getProducts();
		model.addAttribute("products", products);
		return "shop";// redirect same page
	}

	@PostMapping("/remove-from-cart/{productId}")
	public String removeFromCart(@PathVariable int productId, HttpSession session, Model model) {
		if (session.getAttribute("userId") == null) {
			model.addAttribute("msg", "Please Login to manage cart");
			return "login";
		}
		productService.removeToCart(productId);

		return "cart"; // always redirect after POST
	}

	@GetMapping("/buy-now")
	public String buyProducts(Model model, HttpSession session) {
		if (session.getAttribute("userId") == null) {
			model.addAttribute("msg", "Please Login to checkout");
			return "login";
		}
		List<Product> cartProducts = productService.getCartProducts();
		model.addAttribute("cartProducts", cartProducts);
		model.addAttribute("totalPrice", productService.getTotalPrice());
		model.addAttribute("totalBill", productService.getTotalBill());
		return "bill";
	}
}
