package com.example.repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.example.model.Booking;
import com.example.model.PackageDetails;

@Repository
public interface PackageRepo extends JpaRepository<PackageDetails, Long> {
 

	@Query("SELECT COUNT(pid), destination FROM PackageDetails GROUP BY destination")
	List<String> findCountpackageByDest();
	
	@Query("SELECT destination FROM PackageDetails GROUP BY destination")
	List<String> findpackageByDest();
	
	
}
