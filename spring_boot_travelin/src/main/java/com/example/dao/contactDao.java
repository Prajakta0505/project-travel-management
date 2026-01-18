package com.example.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.model.ContactForm;
import com.example.repo.ContactRepo;
import com.example.service.HomeService;

@Service
public class contactDao implements HomeService {

	@Autowired
	private ContactRepo contactRepo;
	
	@Override
	public void savecontact(ContactForm contactform) {

		contactRepo.save(contactform);
	}

	@Override
	public List<ContactForm> listofcontactdetails() {

		return contactRepo.findAll();
	}

}
