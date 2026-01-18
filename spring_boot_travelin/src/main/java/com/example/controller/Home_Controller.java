package com.example.controller;

import java.sql.Date;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.example.model.Booking;
import com.example.model.ContactForm;
import com.example.model.PackageDetails;
import com.example.model.User;
import com.example.repo.PackageRepo;
import com.example.service.HomeService;
import com.example.service.PackageService;
import com.example.service.UserService;

@Controller
public class Home_Controller {

	@Autowired
	PackageRepo repo;
	
	@Autowired
	PackageService service;
	
	@Autowired
   UserService usr;
	
	@Autowired
	private HomeService homeservice;
	
	@RequestMapping("/")
	public String index(ModelMap map,HttpServletRequest req) {

		try {
		HttpSession session = req.getSession(false);
		int id = (int) session.getAttribute("id");
		long mobile = (Long) session.getAttribute("username");
		if (session == null || session.getAttribute("username") == null) {
			map.addAttribute("display1","hidden;");

		} else {
			map.addAttribute("display","hidden;");

		}
		
		
		List<PackageDetails> list = service.getAllpackage();
		int packageCount=list.size();
		map.addAttribute("pcount",packageCount);
		
		List<User> data = usr.getAll();
		int userCount=data.size();
		map.addAttribute("ucount",userCount);
		
		// System.out.println(list);
		map.addAttribute("data", list);
		
	

		return "index";
	}
		catch(Exception e) {
			System.out.println(e);
			map.addAttribute("display","hidden;");

			return "index";

		}
	}

	

	@RequestMapping("/index")
	public String home(ModelMap map) {
		List<PackageDetails> list = service.getAllpackage();
	
		int packageCount=list.size();
		map.addAttribute("pcount",packageCount);
		
		List<User> data = usr.getAll();
		int userCount=data.size();
		map.addAttribute("ucount",userCount);
		
		
		
		
		// System.out.println(list);
		map.addAttribute("data", list);
		return "index";
	}

	@RequestMapping("/about")
	public String about() {
		return "about";
	}

	@RequestMapping("/destination-list")
	public String destination_list(ModelMap map) {
		List < String > result = repo.findpackageByDest();
		 System.out.println(result);

		 map.addAttribute("data",result);
		return "destination-list";
	}

	@RequestMapping("/destination-detail")
	public String destination_detail(@RequestParam("destination") String destination, ModelMap map) {
		System.out.println(destination);
		 
		List<PackageDetails> pkg = service.getPackageByName(destination);
		
		System.out.println(pkg);
		map.addAttribute("list",pkg);
return "destination-detail";
	}

	@RequestMapping("/tour-list")
	public String tour_list(ModelMap map) {

		List<PackageDetails> list = service.getAllpackage();
		// System.out.println(list);
		map.addAttribute("data", list);
		return "tour-list";
	}

	@RequestMapping("/services")
	public String service() {
		return "services";
	}

	@RequestMapping("/gallery")
	public String gallery() {
		return "gallery";
	}

	@RequestMapping("/faq")
	public String faq() {
		return "faq";
	}

	@RequestMapping("/contact")
	public String contact() {
		return "contact";
	}

	@RequestMapping("/login")
	public String login() {
		return "login";
	}

	@RequestMapping("/signup")
	public String signup() {
		return "signup";
	}

	@RequestMapping("/booking")
	public String booking(HttpServletRequest req, @RequestParam("id") long pid, ModelMap map) {
		HttpSession session = req.getSession(false);
		try {
			long mobile = (Long) session.getAttribute("username");
			int id = (int) session.getAttribute("id");
		} catch (Exception e) {
			return "redirect:login";
		}

		int id = (int) session.getAttribute("id");

		double tax = 0.05;
		map.addAttribute("gst", tax);

		User s = usr.getById(id);
		// System.out.println("book: "+s);
		map.addAttribute("data", s);

		PackageDetails list = service.getPackage(pid);

		// PackageDetails list = service.getPackage(pid);
		System.out.println("book:" + list);
		map.addAttribute("s1", list);
		map.addAttribute("list1", list);

		return "booking";
	}
	

	
	@RequestMapping("/payment")
	public String payment(HttpServletRequest req,@RequestParam("pid") long pid, ModelMap map) {
		HttpSession session = req.getSession(false);
		int id=(int) session.getAttribute("id");
		long mobile = (Long) session.getAttribute("username");
		if (session == null || session.getAttribute("username") == null) {
			return "redirect:/login";

		} else {
			 id=(int)session.getAttribute("id");
			 User s =usr.getById(id);	
			 PackageDetails list = service.getPackage(pid);
			 
		System.out.println("payment: "+s);
			System.out.println("payment: "+list);
				 
			return "redirect:booking";		
			}
	}

	
	
	@RequestMapping("/tour-grid")
	public String tour_grid(ModelMap map) {
		List<PackageDetails> list = service.getAllpackage();
		// System.out.println(list);
		map.addAttribute("data", list);

		
		return "tour-grid";
	}

	@RequestMapping("/edit")
	public String edit() {
		return "edit";
	}

	@RequestMapping("/singletour")
	public String singletour(@RequestParam("id") long id, ModelMap map) {
		// PackageDetails list1= service.getPackage(id);
		// System.out.println(list1);
		// map.addAttribute("data1",list1);
		return "redirect:tour-single";
	}

	@RequestMapping("/tour-single")
	public String tour_single(@RequestParam("id") long id, ModelMap map) {

		PackageDetails list = service.getPackage(id);
		//System.out.println(list);
		double tax=0.05;
		map.addAttribute("data", list);
		map.addAttribute("gst",tax);
		return "tour-single";
	}

	@RequestMapping("/checkbook")
	public String checkbook(HttpServletRequest req,@RequestParam("pid") long pid, ModelMap map) {
		HttpSession session = req.getSession(false);
		try {
		long mobile = (Long) session.getAttribute("username");
		int id=(int)session.getAttribute("id");
		}
		catch(Exception e) {
			return "redirect:login";
		}
		int id=(int)session.getAttribute("id");
		PackageDetails list = service.getPackage(pid);
		
		User user= usr.getById(id);
	
		 // random number gen.
		int min = 10000000;
		int max = 99999999;
		int pin = (int) (Math.random() * (max - min + 1) + min);
		// end random number gen.
		System.out.println("random number is :" + pin);

		//for current date
		 long millis=System.currentTimeMillis();  
	      
		// creating a new object of the class Date  
	    Date date = new Date(millis);       
	    System.out.println(date);   
	
	    
	 //  Transaction trx= trxservice.savetrx(tr);

	  	Booking booking =new Booking();
	  	
	  	booking.setUser(user);
	  	booking.setPackagedetails(list);
	  	booking.setTrxnum(pin);
	  	booking.setTrxDate(date);
		booking.setAmount(list.getPrice());
		    booking.setStatus(true);

		user.getBooking().add(booking);
		
		service.savelist(list);
		usr.saveUser(user);
		return "redirect:booked";
	}
	
	
	
	@ResponseBody
	@RequestMapping("thankyou/{fullname}/{llastname}/{email}/{phnumber}/{comment}")
	public void contactdetails(@PathVariable("fullname") String fname, @PathVariable("llastname") String lname
			, @PathVariable("email") String email, @PathVariable("phnumber") String phnumber, @PathVariable("comment") String comment){
		
		ContactForm contactForm=new ContactForm();
		
		contactForm.setUsername(fname+" "+lname);
		contactForm.setEmail(email);
		contactForm.setPhone(phnumber);
		contactForm.setMsg(comment);
		
		homeservice.savecontact(contactForm);
		
	}

}
