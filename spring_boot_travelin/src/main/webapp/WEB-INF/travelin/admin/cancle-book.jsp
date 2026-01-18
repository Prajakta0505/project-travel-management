<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">
<meta name="description" content="Travelin Responsive HTML Admin Dashboard Template based on Bootstrap 5">
<meta name="author" content="Travelin">
<title>Travelin - Travel Tour Booking HTML Templates</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com">
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">


<link rel="stylesheet" href="assets/vendors/core/core.css">
<link rel="stylesheet" type="text/css" href="assets/css/fontawesome/css/all.css">


<link rel="stylesheet" href="assets/vendors/bootstrap-datepicker/bootstrap-datepicker.min.css">


<link rel="stylesheet" href="assets/fonts/feather-font/css/iconfont.css">


<link rel="stylesheet" href="assets/css/style.css">

<link rel="shortcut icon" href="../images/favicon.png" />
</head>
<body>
<div class="main-wrapper">
<nav class="sidebar">
<div class="sidebar-header">
<a href="../index" class="sidebar-brand">
<img src="../images/logo.png" alt="logo" class="w-75">
</a>
<div class="sidebar-toggler not-active">
<span></span>
<span></span>
<span></span>
</div>
</div>
<div class="sidebar-body">
<ul class="nav">
<li class="nav-item active">
<a href="dashboard" class="nav-link">
<i class="fa-sharp fa-solid fa-house-user"></i>
<span class="link-title">Dashboard</span>
</a>
</li>
<!-- <li class="nav-item">
<a class="nav-link" data-bs-toggle="collapse" href="#events" role="button" aria-expanded="false" aria-controls="events">
<i class="fa-sharp fa-solid fa-route"></i><span class="link-title">Package Management</span>
<i class="link-arrow" data-feather="chevron-down"></i>
</a>
<div class="collapse" id="events">
<ul class="nav sub-menu"> -->
<li class="nav-item">
<a href="packages" class="nav-link">
<i class="fa-sharp fa-solid fa-folder"></i>
<span class="link-title">All Package Lists</span></a>
</li>

<li class="nav-item">
<a href="add_package" class="nav-link">
<i class="fa-sharp fa-solid fa-rectangle-history-circle-plus"></i>
<i class="fa-sharp fa-solid fa-folder-plus"></i>
<span class="link-title">Add Package</span></a>
</li>
<!-- 
</ul>
</div>
</li>
 -->

<li class="nav-item">
<a href="user-manage" class="nav-link">
<i class="fa-solid fa-user-check"></i>
<span class="link-title">User Details</span>
</a>
</li>
<li class="nav-item">
<a href="booking-details" class="nav-link">
<i class="fa-sharp fa-solid fa-globe"></i>
<span class="link-title">Booking Details</span>
</a>
</li>
<li class="nav-item">
<a href="cancle-book" class="nav-link">
<i class="fa-solid fa-money-bill-transfer"></i>
<span class="link-title">Cancel Booking Section</span>
</a>
</li>
<li class="nav-item">
<a href="adlogout" class="nav-link">
<i class="fa-solid fa-right-from-bracket"></i>
<span class="link-title">Logout</span>
</a>
</li>
</ul>
</div>
</nav>
<div class="page-wrapper">

<nav class="navbar">
<a href="#" class="sidebar-toggler">
<i data-feather="menu"></i>
</a>
<div class="navbar-content">
<form class="search-form w-25">
<div class="input-group">
<div class="input-group-text">
<i data-feather="search"></i>
</div>
<input type="text" class="form-control" id="navbarForm" placeholder="Search here...">
</div>
</form>
<ul class="navbar-nav">
<li class="nav-item dropdown">
<a class="nav-link dropdown-toggle" href="#" id="profileDropdown" role="button" data-bs-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
<!--<i class="fas fas-user  rounded-circle"  alt="profile"></i>-->
<img class="wd-30 ht-30 rounded-circle" src="../images/reviewer/1.jpg"  alt="profile">
</a>
<div class="dropdown-menu p-0" aria-labelledby="profileDropdown">
<div class="d-flex flex-column align-items-center border-bottom px-5 py-3">
<div class="mb-3">
<img class="wd-80 ht-80 rounded-circle" src="../images/reviewer/1.jpg" alt="">
</div>
<div class="text-center">
<p class="tx-16 fw-bolder">Admin</p>
<p class="tx-12 text-muted"><a href="/cdn-cgi/l/email-protection" class="__cf_email__" data-cfemail="5d3338312e3233331d3a303c3431733e3230">[email&#160;protected]</a></p>
</div>
</div>
<ul class="list-unstyled p-1">
<li class="dropdown-item py-2">
<a href="adlogout" class="nav-link text-body ms-0">
<i class="me-2 icon-md" data-feather="log-out"></i>
<span>Log Out</span>
</a>
</li>
</ul>
</div>
</li>
</ul>
</div>
</nav>

<div class="page-content">
<nav class="page-breadcrumb d-flex align-items-center justify-content-between">
<ol class="breadcrumb mb-0">
<li class="breadcrumb-item"><a href="dashboard">Dashboard</a></li>
<li class="breadcrumb-item active" aria-current="page">Booking Lists</li>
</ol>
<a href="dashboard" class="btn btn-primary"><i class="link-icon" data-feather="arrow-left"></i> Back To List</a>
</nav>
<div class="search-box p-4 bg-white rounded mb-3 box-shadow">
<form class="forms-sample">
<div class="row align-items-center">
<div class="col-lg-3">
<h5>Doctor Schedule Lists</h5>
</div>
<div class="col-lg-4 col-md-4">
<input type="text" placeholder="Search by ads title" class="form-control">
</div>
<div class="col-lg-2 col-md-4">
<select class="form-select form-select-lg">
<option selected>Show Entries</option>
<option value="1">Pending</option>
<option value="2">Verified</option>
<option value="3">Cancel</option>
</select>
</div>
<div class="col-lg-3 col-md-4">
<select class="form-select form-select-lg">
<option selected>Category</option>
<option value="1">One</option>
<option value="2">Two</option>
<option value="3">Three</option>
</select>
</div>
</div>
</form>
</div>
<div class="row">
<div class="col-md-12 grid-margin stretch-card">
<div class="card">
<div class="card-body">
<div class="table-responsive">
<table id="dataTableExample" class="table">
<thead>
<tr>
<th></th>
<th>ID</th>
<th>Name</th>
<th>Contact No.</th>
<th>Destination</th>
<th>City</th>
<th>Booking Date</th>
<th>No. Of Person</th>
<th>Packages</th>
<th class="text-center">Published</th>
<th class="text-center">Action</th>
</tr>
</thead>
<tbody>
<tr>
<td><input type="radio" class="form-check-input" name="gender_radio" id="gender1"></td>
<td>1</td>
<td>Suroj Karki</td>
<td>9841000000</td>
<td>Japan</td>
<td>Tokyo</td>
<td>2022/05/22</td>
<td>4</td>
<td>4 days 5 nights</td>
<td class="text-center">
<span class="verify bg-primary">Pending</span>
</td>
<td class="text-center">
<ul class="d-flex list-unstyled mb-0 justify-content-center">
<li class="me-2"><a href="#" data-bs-toggle="modal" data-bs-target="#viewappoint"><i class="link-icon" data-feather="eye"></i></a></li>
<li class="me-2"><a href="#"><i class="link-icon" data-feather="edit"></i></a></li>
<li><a href="#"><i class="link-icon" data-feather="delete"></i></a></li>
</ul>
</td>
</tr>
<tr>
<td><input type="radio" class="form-check-input" name="gender_radio" id="gender1"></td>
<td>1</td>
<td>Suroj Karki</td>
<td>9841000000</td>
<td>Japan</td>
<td>Tokyo</td>
<td>2022/05/22</td>
<td>4</td>
<td>4 days 5 nights</td>
<td class="text-center">
<select class="form-select form-select-lg">
<option selected>Pending</option>
<option value="1">Verified</option>
<option value="2">Cancel</option>
</select>
</td>
<td class="text-center">
<ul class="d-flex list-unstyled mb-0 justify-content-center">
<li class="me-2"><a href="#" data-bs-toggle="modal" data-bs-target="#viewappoint"><i class="link-icon" data-feather="eye"></i></a></li>
<li class="me-2"><a href="#"><i class="link-icon" data-feather="edit"></i></a></li>
<li><a href="#"><i class="link-icon" data-feather="delete"></i></a></li>
</ul>
</td>
</tr>
<tr>
<td><input type="radio" class="form-check-input" name="gender_radio" id="gender1"></td>
<td>1</td>
<td>Suroj Karki</td>
<td>9841000000</td>
<td>Japan</td>
<td>Tokyo</td>
<td>2022/05/22</td>
<td>4</td>
<td>4 days 5 nights</td>
<td class="text-center">
<select class="form-select form-select-lg">
<option selected>Pending</option>
<option value="1">Verified</option>
<option value="2">Cancel</option>
</select>
</td>
<td class="text-center">
<ul class="d-flex list-unstyled mb-0 justify-content-center">
<li class="me-2"><a href="#" data-bs-toggle="modal" data-bs-target="#viewappoint"><i class="link-icon" data-feather="eye"></i></a></li>
<li class="me-2"><a href="#"><i class="link-icon" data-feather="edit"></i></a></li>
<li><a href="#"><i class="link-icon" data-feather="delete"></i></a></li>
</ul>
</td>
</tr>
<tr>
<td><input type="radio" class="form-check-input" name="gender_radio" id="gender1"></td>
<td>1</td>
<td>Suroj Karki</td>
<td>9841000000</td>
<td>Japan</td>
<td>Tokyo</td>
<td>2022/05/22</td>
<td>4</td>
<td>4 days 5 nights</td>
<td class="text-center">
<select class="form-select form-select-lg">
<option selected>Pending</option>
<option value="1">Verified</option>
<option value="2">Cancel</option>
</select>
</td>
<td class="text-center">
<ul class="d-flex list-unstyled mb-0 justify-content-center">
<li class="me-2"><a href="#" data-bs-toggle="modal" data-bs-target="#viewappoint"><i class="link-icon" data-feather="eye"></i></a></li>
<li class="me-2"><a href="#"><i class="link-icon" data-feather="edit"></i></a></li>
<li><a href="#"><i class="link-icon" data-feather="delete"></i></a></li>
</ul>
</td>
</tr>
 </tbody>
</table>
</div>
</div>
</div>
</div>
</div>
<div class="row">
<div class="dataTables_paginate">
<ul class="pagination">
<li class="paginate_button page-item">
<a href="#" class="page-link">Previous</a>
</li>
<li class="paginate_button page-item active"><a href="#" class="page-link">1</a></li>
<li class="paginate_button page-item"><a href="#" class="page-link">2</a></li>
<li class="paginate_button page-item"><a href="#" class="page-link">3</a></li>
<li class="paginate_button page-item"><a href="#" class="page-link">Next</a></li>
</ul>
</div>
</div>
</div>


<footer class="footer d-flex flex-column flex-md-row align-items-center justify-content-between px-4 py-3 border-top small">
</footer>

</div>
</div>
<div class="modal fade" id="viewappoint" tabindex="-1" aria-labelledby="viewappoint" aria-hidden="true">
<div class="modal-dialog">
<div class="modal-content">
<div class="modal-header text-center">
<h5 class="modal-title" id="exampleModalLabel">Add Content</h5>
</div>
<div class="modal-body">
<table id="dataTableExample" class="table">
<tbody>
<tr>
<td>Appointment Date</td>
<td>2022/04/25</td>
</tr>
<tr>
<td>Patient Name</td>
<td>Suraj Karki</td>
</tr>
<tr>
<td>Age</td>
<td>32</td>
</tr>
<tr>
<td>Gender</td>
<td>Male</td>
</tr>
<tr>
<td>Contact No.</td>
<td>9841000000</td>
</tr>
<tr>
<td>Department</td>
<td>Cardiology</td>
</tr>
<tr>
<td>Doctor Name</td>
<td>Dr. Keshav Raj</td>
</tr>
<tr>
<td>Appointment Time</td>
<td>7.30 AM</td>
</tr>
<tr>
<td>Note</td>
<td>Here goes something note</td>
</tr>
<tr>
<td>REASON</td>
<td>Here goes something reason</td>
</tr>
</tbody>
</table>
</div>
</div>
</div>
</div>
<script src="assets/vendors/core/core.js"></script>


<script src="assets/vendors/bootstrap-datepicker/bootstrap-datepicker.min.js"></script>


<script src="assets/vendors/feather-icons/feather.min.js"></script>
<script src="assets/js/template.js"></script>


<script src="assets/js/datepicker.js"></script>

</body>
</html> 