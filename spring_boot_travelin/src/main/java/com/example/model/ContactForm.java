package com.example.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class ContactForm {

	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private long id;
	
	private String username;
	
	private String email;
	
	private String phone;
	
	private String msg;
	
	

	public ContactForm() {
		super();
	}

	public ContactForm(long id, String username, String email, String phone, String msg) {
		super();
		this.id = id;
		this.username = username;
		this.email = email;
		this.phone = phone;
		this.msg = msg;
	}

	public long getId() {
		return id;
	}

	public void setId(long id) {
		this.id = id;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getMsg() {
		return msg;
	}

	public void setMsg(String msg) {
		this.msg = msg;
	}

	@Override
	public String toString() {
		return "contactform [id=" + id + ", username=" + username + ", email=" + email + ", phone=" + phone + ", msg="
				+ msg + "]";
	}
	
	
}
