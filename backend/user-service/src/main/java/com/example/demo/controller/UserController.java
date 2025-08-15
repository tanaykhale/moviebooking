package com.example.demo.controller;



import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.demo.dto.UserLogin;
import com.example.demo.dto.UserRegister;
import com.example.demo.entity.User;
import com.example.demo.service.UserService;

@RestController
@RequestMapping("/api/users")
public class UserController {

	@Autowired
	UserService uservice;
	
	
	
	@PostMapping("/register")
	public User register(@RequestBody UserRegister ur) {
		return uservice.register(ur);
	}
	@PostMapping("/login")
	public User login(@RequestBody UserLogin u) {
		return uservice.login(u);
	}
	@GetMapping("/profile/{id}")
	public User profile(@PathVariable int id) {
		return uservice.profile(id);
	}
}
