package com.example.demo.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.demo.entity.Movie;
import com.example.demo.entity.Show;
import com.example.demo.entity.Theater;
import com.example.demo.service.MovieService;

@RestController
@RequestMapping("/api/movies")
public class MovieController {

	@Autowired
	MovieService mservice;
	
	@GetMapping("/")
	public List<Movie> getAll(){
		return mservice.getAll();
	}
	@GetMapping("/{id}")
	public Movie getById(@PathVariable int id) {
		return mservice.getById(id);
	}
	@GetMapping("/shows/{id}")
	public Show getByMid(@PathVariable int id) {
		return mservice.getAllByMovieId(id);
	}
	@GetMapping("/theaters")
	public List<Theater> getAllTheater(){
		return mservice.getAllTheater();
	}
}
