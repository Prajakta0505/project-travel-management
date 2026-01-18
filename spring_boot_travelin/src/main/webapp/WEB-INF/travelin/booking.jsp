<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="zxx">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Travelin - Travel Tour Booking HTML Templates</title>

<link rel="shortcut icon" type="image/x-icon" href="images/favicon.png">

<link href="css/bootstrap.min.css" rel="stylesheet" type="text/css">

<link href="css/style.css" rel="stylesheet" type="text/css">

<link href="css/plugin.css" rel="stylesheet" type="text/css">

<link href="css/fontawesome/css/all.css" rel="stylesheet">


<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.11.2/css/all.min.css">
<link rel="stylesheet" href="fonts/line-icons.css" type="text/css">
</head>

<div id="preloader">
<div id="status"></div>
</div>


<!-- new menu -->
<header class="main_header_area">
<div class="header-content py-1 bg-theme">
<div class="container d-flex align-items-center justify-content-between">
<div class="links">
<ul>
<!--
<li><a href="#" class="white"><i class="fa fa-calendar"></i> Thursday, Mar 26, 2021</a></li>-->
<li><a href="#" class="white"><i class="fa fa-location-dot"></i> Pune, India</a></li>
<li><a href="#" class="white"><i class="fa fa-clock"></i> Mon-Fri: 10 AM - 5 PM</a></li>
</ul>
</div>
<div class="links float-right">
<ul>
<li><a href="#" class="white"><i class="fa-brands fa-facebook" aria-hidden="true"></i></a></li>
<li><a href="#" class="white"><i class="fa-brands fa-twitter" aria-hidden="true"></i></a></li>
<li><a href="#" class="white"><i class="fa-brands fa-instagram" aria-hidden="true"></i></a></li>
<li><a href="#" class="white"><i class="fa-brands fa-linkedin " aria-hidden="true"></i></a></li>
</ul>
</div>
</div>
</div>

<div class="header_menu" id="header_menu">
<nav class="navbar navbar-default">
<div class="container-fluid">
<div class="navbar-flex d-flex align-items-center justify-content-between w-100 pb-3 pt-3">

<div class="navbar-header">
<a class="navbar-brand" href="index">
<img src="images/logo.png" alt="image">
</a>
</div>

<div class="navbar-collapse1 d-flex align-items-center" id="bs-example-navbar-collapse-1">
<ul class="nav navbar-nav" id="responsive-menu">
<li class="dropdown submenu active">
<a href="index" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Home </a>
</li>
<li><a href="about">About Us</a></li>
<li class="submenu dropdown">
<a href="destination-list" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Destinations </a>
</li>
<li class="submenu dropdown">
<a href="tour-list" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Packages <i class="fa fa-caret-down"></i> </a>
</li><li class="submenu dropdown">
<a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Pages <i class="fa fa-caret-down"></i></a>

<ul class="dropdown-menu">
<li><a href="services">Services</a></li>
<li><a href="gallery">Gallery</a></li>
<li><a href="faq">FAQ</a></li>
</ul>
</li>
<li class="submenu dropdown">
<a href="contact" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Contact </a>
</li>
<li class="search-main"><div class="search">  
    <input type="text" class="input" placeholder="Search...">  
    <button class="btn">  
     <i class="fas fa-search"></i>  
    </button>  
   </div>  </li>
</ul>
</div>
<div class="register-login d-flex align-items-center">
<a href="login"  class="me-3 nir-btn white">
<i class="fa fa-user"></i> Login/Register
</a>
<!-- 
<a href="tour-list" class="nir-btn white">Book Now</a>-->
</div>
<div id="slicknav-mobile"></div>
</div>
</div>
</nav>
</div>
</header>

<section class="breadcrumb-main pb-20 pt-14" style="background-image: url(images/bg/bg1.jpg);">
<div class="section-shape section-shape1 top-inherit bottom-0" style="background-image: url(images/shape8.png);"></div>
<div class="breadcrumb-outer">
<div class="container">
<div class="breadcrumb-content text-center">
<h1 class="mb-3">Booking</h1>
<nav aria-label="breadcrumb" class="d-block">
<ul class="breadcrumb">
<li class="breadcrumb-item"><a href="#">Home</a></li>
<li class="breadcrumb-item active" aria-current="page">Booking</li>
</ul>
</nav>
</div>
</div>
</div>
<div class="dot-overlay"></div>
</section>

<section class="trending pt-6 pb-0 bg-lgrey">
<div class="container">
<div class="row">
<div class="col-lg-8 mb-4">
<div class="payment-book">
<div class="booking-box">
<div class="customer-information mb-4">
<h3 class="border-b pb-2 mb-2">Traveller Information</h3>
<form class="mb-2">
<h5>Let us know who you are</h5>
<div class="row">
<div class="col-md-2">
<div class="form-group mb-2">
<label>Title</label>
<div class="input-box">
<select class="niceSelect">
<option value="0">Select</option>
<option value="1">Mr.</option>
<option value="2">Mrs.</option>
</select>
</div>
</div>
</div>
<div class="col-md-10">
<div class="form-group mb-2">
<label>Full Name</label>
<input type="text" placeholder="First Name" value=" ${data.fullname }" readonly>
</div>
</div>

<div class="col-md-6">
<div class="form-group mb-2">
<label>Email</label>
<input type="email" placeholder="Email Address" value=" ${data.email}" readonly>
</div>
</div>
<div class="col-md-6">
<div class="form-group mb-2">
<label>Phone</label>
<input type="text" placeholder="Phone No." value="${data.mobN }" readonly>
</div>
</div>
<div class="col-md-6">
<div class="form-group mb-2">
<label>Adhar No.</label>
<input type="text" placeholder="Phone No." value="${data.adharN }" readonly>
</div>
</div>
<div class="col-md-6">
<div class="form-group mb-2">
<label>Address Line </label>
<input type="text" placeholder="Address line 1" value="${data.address }" readonly>
</div>
</div>
</div>
</form>
</div>
<div class="customer-information card-information">
<h3 class="border-b pb-2 mb-2">How do you want to pay?</h3>
<div class="trending-topic-main">

<ul class="nav nav-tabs nav-pills nav-fill w-50" id="postsTab1" role="tablist">
<li class="nav-item me-2 ms-0" role="presentation">
<button aria-controls="card" aria-selected="false" class="nav-link active" data-bs-target="#card" data-bs-toggle="tab" id="card-tab" role="tab" type="button">Credit/Debit card</button>
</li>
<li class="nav-item m-0" role="presentation">
<button aria-controls="paypal" aria-selected="true" class="nav-link" data-bs-target="#paypal" data-bs-toggle="tab" id="paypal-tab" role="tab" type="button">Digital Payment</button>
</li>
</ul>

<div class="tab-content" id="postsTabContent1">

<div aria-labelledby="card-tab" class="tab-pane fade active show" id="card" role="tabpanel">
<form>
<h5 class="mb-2 border-b pb-2"><i class="fa fa-credit-card"></i> Credit Card</h5>
<div class="row align-items-center">
<div class="col-md-8">
<div class="card-detail">
<div class="row">
<div class="col-md-6">
<div class="form-group mb-2">
<label>Card Holder Number</label>
<input type="text">
</div>
</div>
<div class="col-md-6">
<div class="form-group mb-2">
<label>Card Number</label>
<input type="text" placeholder="**** **** **** ****">
</div>
</div>
<div class="col-md-6">
<div class="form-group mb-2">
 <label>Expiry Date</label>
<input type="text" placeholder=" Expiry Date">
</div>
</div>
<div class="col-md-6">
<div class="form-group">
<label>CVC/CVV</label>
<input type="text" placeholder="CVC/CVV">
</div>
</div>
</div>
</div>
</div>
<div class="col-md-4">
<img src="images/cc.png" alt="" class="rounded">
</div>
</div>
</form>
</div>

<div aria-labelledby="paypal-tab" class="tab-pane fade" id="paypal" role="tabpanel">
<div class="paypal-card">
<h5 class="mb-2 border-b pb-2"><i class="fab fa-paypal"></i> Paypal</h5>
<ul class="">
<li class="d-block">To make the payment process secure and complete you will be redirected to Paypal Website.</li>
<li class="d-block">
<a href="" class="theme">Checkout via Paypal <i class="fa fa-long-arrow-alt-right"></i></a>
</li>
</ul>
</div>
</div>
</div>
</div>
<div class="booking-terms border-t pt-3 mt-3">
<form class="d-lg-flex align-items-center">
<div class="form-group mb-2 w-75">
<input type="checkbox"> By continuing, you agree to the <a href="#">Terms and Conditions.</a>
</div>
<a href="checkbook?pid=${list1.pid}" class="nir-btn float-lg-end w-25">CONFIRM BOOKING</a>
</form>
</div>
</div>
</div>
</div>
</div>

<div class="col-lg-4 mb-4 ps-ld-4">
<div class="sidebar-sticky">
<div class="sidebar-item bg-white rounded box-shadow overflow-hidden p-3 mb-4">
<h4>Your Booking Details</h4>
<div class="trend-full border-b pb-2 mb-2">
<div class="row">
<div class="col-lg-4 col-md-4">
<div class="trend-item2 rounded">
<a href="destination-single1" style="background-image: url(images/package/${s1.photo2 });"></a>
<div class="color-overlay"></div>
</div>
</div>

<div class="col-lg-8 col-md-8 ps-0">
<div class="trend-content position-relative">
<div class="rating mb-1">
<span class="fa fa-star checked"></span>
<span class="fa fa-star checked"></span>
<span class="fa fa-star checked"></span>
<span class="fa fa-star checked"></span>
<span class="fa fa-star checked"></span>
<small>200 Reviews</small>
</div>
<h5 class="mb-1"><a href="grid-leftfilter">${s1.title }</a></h5>
<h6 class="theme mb-0"><i class="fa fa-location-dot"></i> ${s1.destination }</h6>
</div>
</div>
</div>
</div>

<div class="trend-check border-b pb-2">
<div class="row">
<div class="col-lg-6">
<div class="trend-check-item bg-grey rounded p-3 mb-2">
<p class="mb-0">Check In</p>
<h6 class="mb-0"> ${s1.bsdate }</h6>
<small>15:00 - 22:00</small>
</div>
</div>
<div class="col-lg-6">
<div class="trend-check-item bg-grey rounded p-3 mb-2">
<p class="mb-0">Check Out</p>
<h6 class="mb-0"> ${s1.bedate } </h6>
<small>1:00 - 10:00</small>
</div>
</div>
</div>
</div>
<div class="trend-check border-b pb-2 mb-2">
<p class="mb-0">Total Length of Stay:</p>
<h6 class="mb-0"> ${s1.daynight } Days |  ${s1.daynight - 1} Nights </h6>
<small><a href="#" class="theme text-decoration-underline">travelling on different dates?</a></small>
</div>
</div>
<div class="sidebar-item bg-white rounded box-shadow overflow-hidden p-3 mb-4">
<h4>Your Price Summary</h4>
<table>
<tbody>
<tr>
<td>Select Travellers</td>
<td class="theme2"><select class="niceSelect" id="myDropDown" required >
<option selected>Select</option>
<option value="1">1</option>
<option value="2">2</option>
<option value="3">3</option>
<option value="4">4</option>
<option value="5">5</option>
</select>
</td>
</tr>
<tr>
<td> Package Price/adult</td>
<td class="theme2" id="amount">${s1.price }</td>
</tr>
 <tr>
<td>Number of Travellers</td>
<td class="theme2" id="people">1</td>
</tr>

 <tr>
<td>Tax & fee</td>
<td class="theme2" id="tax"> 0</td>
</tr>
<tr>
<td>Booking Fee</td>
<td class="theme2">Free</td>
</tr>
<tr class="bg-title">
<td class="font-weight-bold white">Amount</td>
<td class="font-weight-bold white" id="total">${s1.price }</td>
</tr>
</tbody>
</table>
</div>
<div class="sidebar-item bg-white rounded box-shadow overflow-hidden p-3">
<h4>Do you have a promo code?</h4>
<input type="text" name="">
<a href="#" class="nir-btn-black mt-2">Apply</a>

</div>
</div>
</div>
</div>
</div>
</section>

<section class="our-partner pb-6 pt-6">
<div class="container">
<div class="section-title mb-6 w-75 mx-auto text-center">
<h4 class="mb-1 theme1">Our Partners</h4>
<h2 class="mb-1">Our Awesome <span class="theme">partners</span></h2>
<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore.</p>
</div>
<div class="row align-items-center partner-in partner-slider">
<div class="col-md-3 col-sm-6">
<div class="partner-item p-4 py-2 rounded bg-lgrey">
<img src="images/cl-1.png" alt="">
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="partner-item p-4 py-2 rounded bg-lgrey">
<img src="images/cl-5.png" alt="">
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="partner-item p-4 py-2 rounded bg-lgrey">
<img src="images/cl-2.png" alt="">
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="partner-item p-4 py-2 rounded bg-lgrey">
<img src="images/cl-3.png" alt="">
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="partner-item p-4 py-2 rounded bg-lgrey">
<img src="images/cl-4.png" alt="">
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="partner-item p-4 py-2 rounded bg-lgrey">
<img src="images/cl-5.png" alt="">
</div>
</div>
</div>
</div>
</section>

<!-- new Footer -->
<footer class="pt-20 pb-4" style="background-image: url(images/background_pattern.png);">
<div class="section-shape top-0" style="background-image: url(images/shape8.png);"></div>

<div class="insta-main pb-10">
<div class="container">
<div class="insta-inner">
<div class="follow-button">
<h5 class="m-0 rounded"><i class="fab fa-instagram"></i> Follow on Instagram</h5>
</div>
<div class="row attract-slider">
<div class="col-md-3 col-sm-6">
<div class="insta-image rounded">
<a href="gallery"><img src="images/temple/insta1.jpg" alt="insta" width="120" height="120"></a>
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="insta-image rounded">
<a href="gallery"><img src="images/temple/insta2.jpg" alt="insta" width="120" height="120"></a>
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="insta-image rounded">
<a href="gallery"><img src="images/temple/insta3.jpg" alt="insta"width="120" height="120"></a>
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="insta-image rounded">
<a href="gallery"><img src="images/temple/insta5.jpg" alt="insta"width="120" height="120"></a>
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="insta-image rounded">
<a href="gallery"><img src="images/temple/insta8.jpg" alt="insta"width="120" height="120"></a>
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="insta-image rounded">
<a href="gallery"><img src="images/temple/insta4.jpg" alt="insta"width="120" height="120"></a>
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="insta-image rounded">
<a href="gallery"><img src="images/temple/insta6.jpg" alt="insta" width="120" height="120"></a>
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="insta-image rounded">
<a href="gallery"><img src="images/temple/insta7.jpg" alt="insta"width="120" height="120"></a>
</div>
</div>
<div class="col-md-3 col-sm-6">
<div class="insta-image rounded">
<a href="gallery"><img src="images/temple/insta9.jpg" alt="insta"width="120" height="120"></a>
</div>
</div>
</div>
</div>
</div>
</div>

<div class="footer-upper pb-4">
<div class="container">
<div class="row">
<div class="col-lg-6 col-md-6 col-sm-12 mb-4 pe-4">
<div class="footer-about">
<img src="images/logo-white.png" alt="">
<p class="mt-3 mb-3 white">
Let us transport you with our highly affordable and reliable packages. Travel in style with a holiday package that guarantees relaxation and extra pampering.</p>
<ul>
<li class="white"><strong>PO Box:</strong> +91 9551515151</li><br>
<li class="white"><strong>Location:</strong> Jangli Maharaj Road, Pune, India</li>
<li class="white"><strong>Email:</strong> travelin@gmail.com</li><br>
<li class="white"><strong>Website:</strong> <a href=www.Travelin.com>www.Travelin.com</a></li>
</ul>
</div>
</div>
<div class="col-lg-6 col-md-6 col-sm-12 mb-4">
<div class="footer-links">
<h3 class="white">Newsletter</h3>
<div class="newsletter-form ">
<p class="mb-3">Join our community of over 200,000 global readers who receives emails filled with news, promotions, and other good stuff.</p>
<form action="#" method="get" accept-charset="utf-8" class="border-0 d-flex align-items-center">
<input type="text" placeholder="Email Address">
<button class="nir-btn ms-2">Subscribe</button>
</form>
</div>
</div>
</div>
</div>
</div>
</div>
<div class="footer-payment">
<div class="container">
<div class="row footer-pay align-items-center justify-content-between text-lg-start text-center">
<div class="col-lg-8 footer-payment-nav mb-4">
<ul class="">
<li class="me-2">We Support:</li>
<li class="me-2"><i class="fab fa-cc-mastercard fs-4"></i></li>
<li class="me-2"><i class="fab fa-cc-paypal fs-4"></i></li>
<li class="me-2"><i class="fab fa-cc-stripe fs-4"></i></li>
<li class="me-2"><i class="fab fa-cc-visa fs-4"></i></li>
<li class="me-2"><i class="fab fa-cc-discover fs-4"></i></li>
</ul>
</div>
</div>
</div>
</div>
<div class="footer-copyright">
<div class="container">
<div class="copyright-inner rounded p-3 d-md-flex align-items-center justify-content-between">
<div class="copyright-text">
<p class="m-0 white">2022 Travelin. All rights reserved.</p>
</div>
<div class="social-links">
<ul>
<li><a href="#"><i class="fab fa-facebook" aria-hidden="true"></i></a></li>
<li><a href="#"><i class="fab fa-twitter" aria-hidden="true"></i></a></li>
<li><a href="#"><i class="fab fa-instagram" aria-hidden="true"></i></a></li>
<li><a href="#"><i class="fab fa-linkedin" aria-hidden="true"></i></a></li>
</ul>
</div>
</div>
</div>
</div>
<div id="particles-js"></div>
</footer>

<div id="back-to-top">
<a href="#"></a>
</div>


<div id="search1">
<button type="button" class="close">Ã—</button>
<form>
<input type="search" value="" placeholder="type keyword(s) here" />
<button type="submit" class="btn btn-primary">Search</button>
</form>
</div>

<script src="js/jquery-3.5.1.min.js"></script>
<script src="js/bootstrap.min.js"></script>
<script src="js/particles.js"></script>
<script src="js/particlerun.js"></script>
<script src="js/plugin.js"></script>
<script src="js/main.js"></script>
<script src="js/custom-swiper.js"></script>
<script src="js/custom-nav.js"></script>

<c:forEach var="s1" items="${list}">
<script type="text/javascript">


$(document).ready(function () {

    $("#myDropDown").change(function (event) {
        var price = [[${s1.price}]];
        var people = $(this).val();
        var gst = [[${gst}]];
        var amount =parseFloat(price*people);
        var tax = parseFloat(amount*gst);
        var total = parseFloat(amount+tax);
        $("#people").html(people);
        $("#tax").html(tax);
        $("#total").html(total);
        $("#amount").html(amount);
         
       /* alert("You have Selected  :: "+people+
        		"\nprice :: "+price+"\namount :: "+amount+
        		"\ngst ::"+gst+	"\ngst(5%) :: "+tax+"\ntotal ::"+total);*/
    });
});



$(function() {


    $("#as").keyup(function() {
   var nop = $("#nop").val();
   var val = $(this).val();
   var formula = parseInt(val/40/nop);
   $("#las").html(formula);
});                                                             



});
</script>
</c:forEach>

</body>
</html>