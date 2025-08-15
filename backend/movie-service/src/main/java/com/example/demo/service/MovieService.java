package com.example.demo.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.entity.Movie;
import com.example.demo.entity.Show;
import com.example.demo.entity.Theater;
import com.example.demo.repository.MovieRepo;
import com.example.demo.repository.ShowRepo;
import com.example.demo.repository.TheaterRepo;

@Service
public class MovieService {
	
	@Autowired
	MovieRepo mrepo;
	
	@Autowired
	ShowRepo srepo;
	
	@Autowired
	TheaterRepo trepo;
	
	public List<Movie> getAll(){
		return mrepo.findAll();
	}
	public Movie getById(int id) {
		Optional<Movie> o=mrepo.findById(id);
		return o.get();
	}
	
	public Show getAllByMovieId(int id) {
		return srepo.getByMovieId(id);
	}
	public List<Theater> getAllTheater(){
		return trepo.findAll();
	}

}
