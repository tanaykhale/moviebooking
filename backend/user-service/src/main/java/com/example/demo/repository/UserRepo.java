package com.example.demo.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.example.demo.entity.User;

public interface UserRepo extends JpaRepository<User, Integer> {

	@Query("select u from User u where u.email=:email and u.password=:password")
	public User getByEmailAndPassword(@Param("email") String email,@Param("password")String password);
}
