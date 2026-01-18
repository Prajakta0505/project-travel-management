package com.example.dao;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.model.Booking;
import com.example.model.PackageDetails;
import com.example.model.User;
import com.example.repo.PackageRepo;
import com.example.repo.UserRepo;
import com.example.service.PackageService;

@Service
public class PackageDao implements PackageService {

	@Autowired
	PackageRepo repo;


	@Override
	public void saveAllPackage(PackageDetails pkgdt) {

		repo.save(pkgdt);
	}

	@Override
	public List<PackageDetails> getAllpackage() {

		 return repo.findAll();
	}

	
	@Override
	public void savelist(PackageDetails list) {
		// TODO Auto-generated method stub
		repo.save(list);
	}

	@Override
	public List<PackageDetails> getPackageByName(String destination) {
		List<PackageDetails> p1=new ArrayList<>();
		
		List<PackageDetails> all = repo.findAll();
		Iterator<PackageDetails> itr = all.iterator();
		while (itr.hasNext()) {
			PackageDetails t = (PackageDetails) itr.next();
			if(destination.toLowerCase().equals(t.getDestination().toLowerCase())) {
			
				System.out.println("jhv"+t);
				p1.add(t);		
				System.out.println(p1);
				
			}else {
				//comment
			}
		}
		return p1;
		//return null;
	}

	@Override
	public PackageDetails getPackage(long pid) {
		List<PackageDetails> all = repo.findAll();
		Iterator<PackageDetails> itr = all.iterator();
		while (itr.hasNext()) {
			PackageDetails t = (PackageDetails) itr.next();
			if (pid == t.getPid()) {
				return t;
			}
		}
		return null;

	}

	@Override
	public PackageDetails getPackageByBooking(String title ) {
	
		List<PackageDetails> all = repo.findAll();
		Iterator<PackageDetails> itr = all.iterator();
		while (itr.hasNext()) {
			PackageDetails t = (PackageDetails) itr.next();
			if (title.equals(t.getTitle().toLowerCase())) {
				System.out.println(t.getTitle());
				return t;
			}	else {
				
			}
		}
		return null;
	}

	@Override
	public List<Booking> getBookingByName(String title) {
		List<PackageDetails> pkg = repo.findAll();
		System.out.println("j"+title);
		System.out.println("j"+pkg);
	
		String name=title.toLowerCase();
		for (PackageDetails packageDetails : pkg) {
			System.out.println("j"+packageDetails);
			System.out.println(packageDetails.getTitle());
			if(title.equals(packageDetails.getTitle().toLowerCase())) {
		
				return packageDetails.getBooking();
				}
		}
		return null;
	}

	@Override
	public List<Booking> getBookingId(long id) {

		PackageDetails pkg= repo.findById(id).get();
	System.out.println(pkg.getBooking());
	
		return null;
	}

		
	
	@Override
	public long getPackageId(String title) {
		List<PackageDetails> pkg = repo.findAll();

		String name = title.toLowerCase();
		for (PackageDetails packageDetails : pkg) {
			System.out.println("j" + packageDetails);
			System.out.println(packageDetails.getTitle());
			if (title.equals(packageDetails.getTitle().toLowerCase())) {

				return packageDetails.getPid();
			}
		}
		return 0;

	}

	@Override
	public Booking getBookingBy(long pid, int bid) {
		PackageDetails pkg= repo.findById(pid).get();
		
		
		List<Booking> booking=pkg.getBooking();
		
		for (Booking booking2 : booking) {
			
			System.out.println(booking2.getPackagedetails());
		}
		
		Iterator<Booking> itr=booking.iterator();
		while(itr.hasNext())
		{
			Booking t=(Booking)itr.next();
			if(bid==t.getBid())
			{
				System.out.println(t);
				return t;
			}
		}

		return null;
	}

	@Override
	public PackageDetails updatePackage(long pid, PackageDetails pkg) {

		PackageDetails p1 = repo.findById(pid).get();
		p1.setTitle(pkg.getTitle());
		p1.setDescription(pkg.getDescription());
		p1.setDestination(pkg.getDestination());
		p1.setBsdate(pkg.getBsdate());
		p1.setBedate(pkg.getBedate());
		p1.setPrice(pkg.getPrice());
		p1.setStrength(pkg.getStrength());
		p1.setDaynight(pkg.getDaynight());
		p1.setPhoto1(pkg.getPhoto1());
		p1.setPhoto2(pkg.getPhoto2());
		p1.setPhoto3(pkg.getPhoto3());
		p1.setPhoto4(pkg.getPhoto4());

		return repo.save(p1);

	}

	@Override
	public List<Booking> getallbookingdetails() {
		// TODO Auto-generated method stub
		List<PackageDetails> findAll = repo.findAll();
		for (PackageDetails packageDetails : findAll) {
			packageDetails.getBooking();
		}
		return null;
	}
	
	
}