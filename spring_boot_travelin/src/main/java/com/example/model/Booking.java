package com.example.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "booking")
public class Booking implements Serializable {
   
	
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int bid;
	
	private User user;
    private PackageDetails packagedetails;
    private long trxnum;
    private double amount;
    private Date trxDate;
    private boolean status;

    @Id
    @ManyToOne
    @JoinColumn(name = "user_id")
    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    @Id
    @ManyToOne
    @JoinColumn(name = "pkg_id")
    public PackageDetails getPackagedetails() {
		return packagedetails;
	}

	public void setPackagedetails(PackageDetails packagedetails) {
		this.packagedetails = packagedetails;
	}

	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	public int getBid() {
		return bid;
	}

	public void setBid(int bid) {
		this.bid = bid;
	}

	@Column(name = "trx_date")
    public Date getTrxDate() {
		return trxDate;
	}

	public void setTrxDate(Date trxDate) {
		this.trxDate = trxDate;
	}

	 @Column(name = "trx_number")
	public long getTrxnum() {
		return trxnum;
	}

	public void setTrxnum(long trxnum) {
		this.trxnum = trxnum;
	}

	 @Column(name = "trx_amount")
	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

	 @Column(name = "trx_status")
	public boolean isStatus() {
		return status;
	}

	public void setStatus(boolean status) {
		this.status = status;
	}

	@Override
	public String toString() {
		return "Booking [bid=" + bid + ", user=" + user + ", packagedetails=" + packagedetails + ", trxnum=" + trxnum
				+ ", amount=" + amount + ", trxDate=" + trxDate + ", status=" + status + "]";
	}

	public Booking(int bid, User user, PackageDetails packagedetails, long trxnum, double amount, Date trxDate,
			boolean status) {
		super();
		this.bid = bid;
		this.user = user;
		this.packagedetails = packagedetails;
		this.trxnum = trxnum;
		this.amount = amount;
		this.trxDate = trxDate;
		this.status = status;
	}

	public Booking() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	
	
	
}