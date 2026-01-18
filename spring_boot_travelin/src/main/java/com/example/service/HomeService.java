package com.example.service;

import java.util.List;

import com.example.model.ContactForm;

public interface HomeService {
	
	public void savecontact(ContactForm contactform);
	
	public List<ContactForm> listofcontactdetails();

}
