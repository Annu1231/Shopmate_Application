package com.shopmate;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

@SpringBootApplication
@ComponentScan
public class ShopmateApplication1Application {

	public static void main(String[] args) {
		SpringApplication.run(ShopmateApplication1Application.class, args);
		System.err.println("Application Started...");
	}

}
