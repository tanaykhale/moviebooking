package com.example.demo.service;

import java.time.LocalDateTime;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.dto.UserLogin;
import com.example.demo.dto.UserRegister;
import com.example.demo.entity.User;
import com.example.demo.repository.UserRepo;

@Service
public class UserService {

	@Autowired
	UserRepo urepo;
	
	public User register(UserRegister ur) {
		User u=new User();
		u.setFname(ur.getFname());
		u.setLname(ur.getLname());
		u.setEmail(ur.getEmail());
		u.setPassword(ur.getPassword());
		u.setPhoneno(ur.getPhoneno());
		u.setCreatedAt(LocalDateTime.now());
		return urepo.save(u);
	}
	public User login(UserLogin u) {
		return urepo.getByEmailAndPassword(u.getEmail(), u.getPassword());
	}
	public User profile(int id) {
		Optional<User> o=urepo.findById(id);
		User u=o.get();
		return u;
	}
}
