package com.example.demo.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.example.demo.entity.Show;

public interface ShowRepo extends JpaRepository<Show, Integer> {

	@Query("select s from Show s where s.movie.movieid=:mid")
	public Show getByMovieId(@Param("mid") int mid);
}
