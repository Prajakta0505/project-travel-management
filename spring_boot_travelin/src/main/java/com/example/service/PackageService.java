package com.example.service;

import java.util.List;

import org.springframework.data.jpa.repository.Query;

import com.example.model.Booking;
import com.example.model.PackageDetails;

public interface PackageService {

	void saveAllPackage(PackageDetails pkgdt);
	
	List<PackageDetails> getAllpackage ();
	
	List<PackageDetails> getPackageByName (String title);
	
	PackageDetails getPackage(long pid);
	
	PackageDetails updatePackage(long pid,PackageDetails pkg);
	
	PackageDetails getPackageByBooking(String title);
	
	Booking getBookingBy(long pid,int bid);

    List<Booking> getBookingByName(String title);

    List<Booking> getallbookingdetails();
    
	 List<Booking> getBookingId(long id);
	
	void savelist(PackageDetails list);
	
	long getPackageId(String title);
	
	//query 
	
	
}
