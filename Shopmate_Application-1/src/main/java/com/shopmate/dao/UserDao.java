package com.shopmate.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.shopmate.model.User;

@Repository
public interface UserDao extends JpaRepository<User, Integer> {

}
