package com.example.controller;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Random;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import com.example.model.Booking;
import com.example.model.ContactForm;
import com.example.model.PackageDetails;
import com.example.model.User;
import com.example.repo.PackageRepo;
import com.example.service.HomeService;
import com.example.service.PackageService;
import com.example.service.UserService;

@Controller
public class Admin_Controller {

	@Autowired
	PackageRepo repo;

	@Autowired
	PackageService service;

	@Autowired
	UserService usr;

	@Autowired
	private HomeService homeService;

	@RequestMapping("/admin")
	public String adminlogin() {
		return "/admin/adminlogin";
	}

	@RequestMapping("/dashboard")
	public String dashboard(ModelMap map) {
		List<PackageDetails> list = service.getAllpackage();

		int packageCount = list.size();
		System.out.println(packageCount);
		map.addAttribute("pcount", packageCount);

		List<User> data = usr.getAll();
		int userCount = data.size();
		System.out.println(userCount);
		map.addAttribute("ucount", userCount);

		return "/admin/dashboard";
	}

	@RequestMapping(value = "adlog", method = RequestMethod.POST)
	public String adlog(@RequestParam("name") String username, @RequestParam("pass") String pass, HttpSession session) {
		if (username.equals("admin") && pass.equals("1234")) {
			System.out.println("Admin Login Successfully");
			session.setAttribute("username", username);
			return "redirect:dashboard";
		}
		return "redirect:admin";
	}

	@RequestMapping("/add_package")
	public String add_package() {
		return "/admin/add_package";
	}

	@RequestMapping("/setting")
	public String setting() {
		return "/admin/setting";
	}

	@RequestMapping("/adgallery")
	public String gallery() {
		return "/admin/adgallery";
	}

	@RequestMapping("/packages")
	public String packages(ModelMap map) {

		List<PackageDetails> list = service.getAllpackage();

		map.addAttribute("data", list);

		return "/admin/packages";
	}

	@RequestMapping(value = "searchbook", method = RequestMethod.POST)
	public String srbook(@RequestParam("title") String name, ModelMap map, HttpServletRequest req) {

		// PackageDetails pkgid=service.getPackageByname(name);
		List<Booking> book = service.getBookingByName(name);
		System.out.println("sd" + book);

		// map.addAttribute("list",book);
		req.setAttribute("name", name);
		req.setAttribute("list", book);
		return "forward:booking-details";

	}

	@RequestMapping("/booking-details")
	public String booking_details(HttpServletRequest req, ModelMap map) {

		List<PackageDetails> allpackage = service.getAllpackage();
		List<Booking> integ = new ArrayList<>(100);
		
		Booking b=new Booking();
//
//		for (PackageDetails packageDetails : allpackage) {
//			
//			String title = packageDetails.getTitle();
//			
//			System.out.println(title);
//			map.addAttribute("listtitle",title);
//
//			List<Booking> booking = packageDetails.getBooking();
//			for (Booking bookin : booking) {
//				int bid = bookin.getBid();
//				long trxnum = bookin.getTrxnum();
//				double amount = bookin.getAmount();
//				Date trxDate = bookin.getTrxDate();
//				
//				b.setBid(bid);
//				b.setTrxnum(trxnum);
//				b.setAmount(amount);
//				b.setTrxDate(trxDate);
//				b.setStatus(bookin.isStatus());
//				b.setUser(bookin.getUser());
//				b.setPackagedetails(bookin.getPackagedetails());
//				integ.add(b);
//				System.out.println();
//				System.out.println();
//				System.out.println(integ);
//				
//			}
//
//
//		}
//		map.addAttribute("list",integ);

		String name = (String) req.getAttribute("name");
		Object a = req.getAttribute("list");
		map.addAttribute("title", name);
		map.addAttribute("title1", name);

		map.addAttribute("list", a);
		return "/admin/booking-details";
	}

	@ResponseBody
	@RequestMapping(value = "view/{bid}/{title}")
	public String display(HttpServletRequest req, @PathVariable("bid") int bid, @PathVariable("title") String title) {

		long pid = service.getPackageId(title);

		Booking booking = service.getBookingBy(pid, bid);
		// Booking booking=service.getBookingByName(title);
		User user = booking.getUser();

		return user.getFullname();
	}

	@ResponseBody
	@RequestMapping(value = "uadd/{bid}/{title}")
	public String add(HttpServletRequest req, @PathVariable("bid") int bid, @PathVariable("title") String title) {

		long pid = service.getPackageId(title);

		Booking booking = service.getBookingBy(pid, bid);
		// Booking booking=service.getBookingByName(title);
		User user = booking.getUser();

		return user.getAddress();
	}

	@ResponseBody
	@RequestMapping(value = "mobile/{bid}/{title}")
	public long mobile(HttpServletRequest req, @PathVariable("bid") int bid, @PathVariable("title") String title) {

		long pid = service.getPackageId(title);

		Booking booking = service.getBookingBy(pid, bid);
		// Booking booking=service.getBookingByName(title);
		User user = booking.getUser();

		return user.getMobN();
	}

	@ResponseBody
	@RequestMapping(value = "ptitle/{bid}/{title}")
	public String ptitle(HttpServletRequest req, @PathVariable("bid") int bid, @PathVariable("title") String title) {

		long pid = service.getPackageId(title);

		Booking booking = service.getBookingBy(pid, bid);
		// Booking booking=service.getBookingByName(title);
		PackageDetails pkg = booking.getPackagedetails();
		return pkg.getTitle();
	}

	@ResponseBody
	@RequestMapping(value = "pdest/{bid}/{title}")
	public String pdest(HttpServletRequest req, @PathVariable("bid") int bid, @PathVariable("title") String title) {

		long pid = service.getPackageId(title);

		Booking booking = service.getBookingBy(pid, bid);
		// Booking booking=service.getBookingByName(title);
		PackageDetails pkg = booking.getPackagedetails();
		return pkg.getDestination();
	}

	@ResponseBody
	@RequestMapping(value = "pdate/{bid}/{title}")
	public String pdate(HttpServletRequest req, @PathVariable("bid") int bid, @PathVariable("title") String title) {

		long pid = service.getPackageId(title);

		Booking booking = service.getBookingBy(pid, bid);
		// Booking booking=service.getBookingByName(title);
		PackageDetails pkg = booking.getPackagedetails();
		return pkg.getBsdate();
	}

	@RequestMapping("/cancle-book")
	public String cancle_book() {
		return "/admin/cancle-book";
	}

	@RequestMapping("/transaction")
	public String transaction() {
		return "/admin/transaction";
	}

	@RequestMapping("/user-manage")
	public String user_manage(ModelMap map) {

		List<User> data = usr.getAll();
		System.out.println(data);
		map.addAttribute("list", data);
		return "/admin/user-manage";
	}

	@RequestMapping("/adlogout")
	public String logout(HttpServletRequest req) {
		HttpSession session = req.getSession();
		session.removeAttribute("username");
		session.invalidate();
		return "redirect:admin";
	}

	// for adding packages
	@RequestMapping(value = "addpackage", method = RequestMethod.POST)
	public String addpackage(@RequestParam("title") String title, @RequestParam("description") String description,
			@RequestParam("destination") String destination, @RequestParam("bsdate") String bsdate,
			@RequestParam("bedate") String bedate, @RequestParam("price") Double price,
			@RequestParam("strength") int strength, @RequestParam("daynight") String daynight,
			@RequestParam("photo1") MultipartFile photo1, @RequestParam("photo2") MultipartFile photo2,
			@RequestParam("photo3") MultipartFile photo3, @RequestParam("photo4") MultipartFile photo4)
			throws IOException {

		PackageDetails pkg = new PackageDetails();

		pkg.setTitle(title);
		pkg.setDescription(description);
		pkg.setDestination(destination);
		pkg.setBsdate(bsdate);
		pkg.setBedate(bedate);
		pkg.setPrice(price);
		pkg.setStrength(strength);
		pkg.setDaynight(daynight);

		// Random String Genearator Start
		// lower limit for LowerCase Letters
		int lowerLimit = 97;

		// lower limit for LowerCase Letters
		int upperLimit = 122;

		Random random = new Random();
		Random random1 = new Random();
		Random random2 = new Random();
		Random random3 = new Random();

		// Create a StringBuffer to store the result
		StringBuffer r = new StringBuffer(20);
		StringBuffer r1 = new StringBuffer(20);
		StringBuffer r2 = new StringBuffer(20);
		StringBuffer r3 = new StringBuffer(20);

		for (int i = 0; i < 20; i++) {

			// take a random value between 97 and 122
			int nextRandomChar = lowerLimit + (int) (random.nextFloat() * (upperLimit - lowerLimit + 1));
			int nextRandomChar1 = lowerLimit + (int) (random1.nextFloat() * (upperLimit - lowerLimit + 1));
			int nextRandomChar2 = lowerLimit + (int) (random2.nextFloat() * (upperLimit - lowerLimit + 1));
			int nextRandomChar3 = lowerLimit + (int) (random3.nextFloat() * (upperLimit - lowerLimit + 1));

			// append a character at the end of bs
			r.append((char) nextRandomChar);
			r1.append((char) nextRandomChar1);
			r2.append((char) nextRandomChar2);
			r3.append((char) nextRandomChar3);

		}

		// ---------photo1 upload----------

		String uploadDir = "D:/Download/update OnlinePilgrimage/Traveline Project/spring_boot_travelin/src/main/resources/static/images/package/"
				+ r1.toString();
		String fileName = StringUtils.cleanPath(photo1.getOriginalFilename());

		// springBoot file upload in specified path
		Path uploadPath = Paths.get(uploadDir);
		if (!Files.exists(uploadPath)) {
			Files.createDirectories(uploadPath);
		}
		try (InputStream inputStream = photo1.getInputStream()) {
			Path filePath = uploadPath.resolve(fileName);
			Files.copy(inputStream, filePath, StandardCopyOption.REPLACE_EXISTING);
			pkg.setPhoto1(fileName);
			inputStream.close();

		} catch (Exception e) {
			throw new IOException("Could not save image file: " + fileName, e);
		}

		// ---------photo2 upload----------

		uploadDir = "D:/Download/update OnlinePilgrimage/Traveline Project/spring_boot_travelin/src/main/resources/static/images/package";
		fileName = StringUtils.cleanPath(photo2.getOriginalFilename());

		// springBoot file upload in specified path
		uploadPath = Paths.get(uploadDir);
		if (!Files.exists(uploadPath)) {
			Files.createDirectories(uploadPath);
		}
		try (InputStream inputStream = photo2.getInputStream()) {
			Path filePath = uploadPath.resolve(fileName);
			Files.copy(inputStream, filePath, StandardCopyOption.REPLACE_EXISTING);
			pkg.setPhoto2(fileName);
			inputStream.close();

		} catch (Exception e) {
			throw new IOException("Could not save image file: " + fileName, e);
		}

		// ---------photo3 upload----------

		uploadDir = "D:/Download/update OnlinePilgrimage/Traveline Project/spring_boot_travelin/src/main/resources/static/images/package";
		fileName = StringUtils.cleanPath(photo3.getOriginalFilename());

		// springBoot file upload in specified path
		uploadPath = Paths.get(uploadDir);
		if (!Files.exists(uploadPath)) {
			Files.createDirectories(uploadPath);
		}
		try (InputStream inputStream = photo3.getInputStream()) {
			Path filePath = uploadPath.resolve(fileName);
			Files.copy(inputStream, filePath, StandardCopyOption.REPLACE_EXISTING);
			pkg.setPhoto3(fileName);
			inputStream.close();

		} catch (Exception e) {
			throw new IOException("Could not save image file: " + fileName, e);
		}

		// ---------photo1 upload----------

		uploadDir = "D:/Download/update OnlinePilgrimage/Traveline Project/spring_boot_travelin/src/main/resources/static/images/package";
		fileName = StringUtils.cleanPath(photo4.getOriginalFilename());

		// springBoot file upload in specified path
		uploadPath = Paths.get(uploadDir);
		if (!Files.exists(uploadPath)) {
			Files.createDirectories(uploadPath);
		}
		try (InputStream inputStream = photo4.getInputStream()) {
			Path filePath = uploadPath.resolve(fileName);
			Files.copy(inputStream, filePath, StandardCopyOption.REPLACE_EXISTING);
			pkg.setPhoto4(fileName);
			inputStream.close();

		} catch (Exception e) {
			throw new IOException("Could not save image file: " + fileName, e);
		}

		System.out.println(pkg);
		service.saveAllPackage(pkg);
		return "redirect:packages";
	}

	// Update Package Details
	@RequestMapping("/editpackage")
	public String adduser(@RequestParam("pid") long pid, ModelMap map) {

		// List<PackageDetails> list=service.getAllpackage();
		PackageDetails pkg = service.getPackage(pid);

		map.addAttribute("list", pkg);

		return "/admin/editpackage";
	}

	@RequestMapping("/updatepkg")
	public String editpackage(@RequestParam("age") Long id, @RequestParam("title") String title,
			@RequestParam("description") String description, @RequestParam("destination") String destination,
			@RequestParam("bsdate") String bsdate, @RequestParam("bedate") String bedate,
			@RequestParam("price") Double price, @RequestParam("strength") int strength,
			@RequestParam("daynight") String daynight, @RequestParam("photo1") MultipartFile photo1,
			@RequestParam("photo2") MultipartFile photo2, @RequestParam("photo3") MultipartFile photo3,
			@RequestParam("photo4") MultipartFile photo4) throws IOException {

		PackageDetails pkg = new PackageDetails();

		long num = id;
		System.out.println("id:" + num);
		pkg.setTitle(title);
		pkg.setDescription(description);
		pkg.setDestination(destination);
		pkg.setBsdate(bsdate);
		pkg.setBedate(bedate);
		pkg.setPrice(price);
		pkg.setStrength(strength);
		pkg.setDaynight(daynight);

		// ---------photo1 upload----------

		String uploadDir = "D:/Download/update OnlinePilgrimage/Traveline Project/spring_boot_travelin/src/main/resources/static/images/package";
		String fileName = StringUtils.cleanPath(photo1.getOriginalFilename());

		// springBoot file upload in specified path
		Path uploadPath = Paths.get(uploadDir);
		if (!Files.exists(uploadPath)) {
			Files.createDirectories(uploadPath);
		}
		try (InputStream inputStream = photo1.getInputStream()) {
			Path filePath = uploadPath.resolve(fileName);
			Files.copy(inputStream, filePath, StandardCopyOption.REPLACE_EXISTING);
			pkg.setPhoto1(fileName);
			inputStream.close();

		} catch (Exception e) {
			throw new IOException("Could not save image file: " + fileName, e);
		}

		// ---------photo2 upload----------

		uploadDir = "D:/Download/update OnlinePilgrimage/Traveline Project/spring_boot_travelin/src/main/resources/static/images/package";
		fileName = StringUtils.cleanPath(photo2.getOriginalFilename());

		// springBoot file upload in specified path
		uploadPath = Paths.get(uploadDir);
		if (!Files.exists(uploadPath)) {
			Files.createDirectories(uploadPath);
		}
		try (InputStream inputStream = photo2.getInputStream()) {
			Path filePath = uploadPath.resolve(fileName);
			Files.copy(inputStream, filePath, StandardCopyOption.REPLACE_EXISTING);
			pkg.setPhoto2(fileName);
			inputStream.close();

		} catch (Exception e) {
			throw new IOException("Could not save image file: " + fileName, e);
		}

		// ---------photo3 upload----------

		uploadDir = "D:/Download/update OnlinePilgrimage/Traveline Project/spring_boot_travelin/src/main/resources/static/images/package";
		fileName = StringUtils.cleanPath(photo3.getOriginalFilename());

		// springBoot file upload in specified path
		uploadPath = Paths.get(uploadDir);
		if (!Files.exists(uploadPath)) {
			Files.createDirectories(uploadPath);
		}
		try (InputStream inputStream = photo3.getInputStream()) {
			Path filePath = uploadPath.resolve(fileName);
			Files.copy(inputStream, filePath, StandardCopyOption.REPLACE_EXISTING);
			pkg.setPhoto3(fileName);
			inputStream.close();

		} catch (Exception e) {
			throw new IOException("Could not save image file: " + fileName, e);
		}

		// ---------photo1 upload----------

		uploadDir = "D:/Download/update OnlinePilgrimage/Traveline Project/spring_boot_travelin/src/main/resources/static/images/package";
		fileName = StringUtils.cleanPath(photo4.getOriginalFilename());

		// springBoot file upload in specified path
		uploadPath = Paths.get(uploadDir);
		if (!Files.exists(uploadPath)) {
			Files.createDirectories(uploadPath);
		}
		try (InputStream inputStream = photo4.getInputStream()) {
			Path filePath = uploadPath.resolve(fileName);
			Files.copy(inputStream, filePath, StandardCopyOption.REPLACE_EXISTING);
			pkg.setPhoto4(fileName);
			inputStream.close();

		} catch (Exception e) {
			throw new IOException("Could not save image file: " + fileName, e);
		}

		System.out.println(pkg);
		service.updatePackage(num, pkg);
		// service.saveAllPackage(pkg);
		return "redirect:packages";
	}

	@RequestMapping("contactusdetails")
	public String contactusdetails(ModelMap map) {

		try {
			List<ContactForm> listofcontactdetails = homeService.listofcontactdetails();
			
			map.addAttribute("data", listofcontactdetails);
			System.out.println(listofcontactdetails);
			return "/admin/contactdetails";
		} catch (Exception e) {
			
			
			System.out.println(e);
			return "/admin/contactdetails";
		}
	}

}
