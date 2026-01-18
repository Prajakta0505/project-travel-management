package com.example.repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.example.model.ContactForm;

@Repository
public interface ContactRepo extends JpaRepository<ContactForm, Long> {

}
