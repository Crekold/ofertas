package com.example.demo.repository;

import com.example.demo.entity.OfertaMedia;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface OfertaMediaRepository extends JpaRepository<OfertaMedia, Long> {
}
