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


<link href="css/fontawesome/css/all.css" rel="stylesheet">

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
<!-- 
<li class="nav-item">
<a href="cancle-book" class="nav-link">
<i class="fa-solid fa-money-bill-transfer"></i>
<span class="link-title">Cancel Booking Section</span>
</a>
</li>
 -->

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
<li class="breadcrumb-item active" aria-current="page">Package</li>
</ol>
<a href="packages" class="btn btn-primary"><i class="link-icon" data-feather="arrow-left"></i> Back To List</a>
</nav>
<div class="row">
<div class="col-md-12 grid-margin stretch-card">
<div class="card">
<div class="card-body">
<form class="row forms-sample" action="updatepkg" method="post" enctype="multipart/form-data">
<div>
<input type="hidden" class="form-control"  name="age"  value="${list.pid }" autocomplete="off" placeholder="">
</div>
<div class="col-lg-6 mb-3">
<label for="subtitle" class="form-label">Title</label>
<input type="text" class="form-control"  name="title"  value="${list.title }" autocomplete="off" placeholder="">
</div>

<div class="col-lg-6 mb-3">
<label for="title" class="form-label">Destination</label>
<input type="text" class="form-control" name="destination" value="${list.destination }" placeholder="">
</div>
<div class="col-lg-6 mb-3">
<label for="title" class="form-label">Start Date</label>
<div class="input-group">
<input type="date" class="form-control" name="bsdate" value="${list.bsdate }">
</div>
</div>
<div class="col-lg-6 mb-3">
<label for="title" class="form-label">End Date</label>
<div class="input-group">
<input type="date" class="form-control" name="bedate" value="${list.bedate }">
</div>
</div>

<div class="col-lg-6 mb-3">
<label for="title" class="form-label">Price</label>
<input type="text" class="form-control" name="price" value="${list.price }" placeholder="">
</div>


<div class="col-lg-6 mb-3">
<label for="title" class="form-label">No. of people</label>
<input type="text" class="form-control" name="strength"  value="${list.strength }"placeholder="">
</div>

<div class="col-lg-6 mb-3">
<label for="title" class="form-label">No. of day & Night</label>
<input type="text" class="form-control" name="daynight" value="${list.daynight }" placeholder="">
</div>

<div class="col-lg-12 mb-3">
<label for="description" class="form-label"> Description</label>
<textarea class="form-control"  rows="10" name="description" >${list.description }</textarea>
</div>

<div class="col-lg-6 mb-3">
<label for="upload" class="form-label">Upload Images1</label>
<input class="form-control" type="file" name="photo1" value="${list.photo1 }">
</div>

<div class="col-lg-6 mb-3">
<label for="upload" class="form-label">Upload Images2</label>
<input class="form-control" type="file" name="photo2" value="${list.photo2 }">
</div>
<div class="col-lg-6 mb-3">
<label for="upload" class="form-label">Upload Images3</label>
<input class="form-control" type="file" name="photo3" value="${list.photo3 }">
</div>
<div class="col-lg-6 mb-3">
<label for="upload" class="form-label">Upload Images4</label>
<input class="form-control" type="file" name="photo4" value="${list.photo4 }">
</div>

<div class="text-center">
<button type="submit" class="btn btn-primary"><i class="link-icon" data-feather="edit"></i> Edit Package</button>
</div>
</form>
</div>
</div>
</div>
</div>
</div>


<footer class="footer d-flex flex-column flex-md-row align-items-center justify-content-between px-4 py-3 border-top small">
</footer>

</div>
</div>
<script src="assets/vendors/core/core.js"></script>


<script src="assets/vendors/tinymce/tinymce.min.js"></script>
<script src="assets/vendors/bootstrap-datepicker/bootstrap-datepicker.min.js"></script>

<script src="assets/vendors/feather-icons/feather.min.js"></script>
<script src="assets/js/template.js"></script>


<script src="assets/js/tinymce.js"></script>
<script src="assets/js/datepicker.js"></script>

</body>
</html> 