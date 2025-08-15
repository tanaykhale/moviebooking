package com.example.demo.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.demo.entity.Theater;

public interface TheaterRepo extends JpaRepository<Theater, Integer> {

}
