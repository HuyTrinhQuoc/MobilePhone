<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="vi_VN"/>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<title>New Tech Online Store</title>
<!-- Preload CSS (only critical files) -->
<link rel="preload" href="frontend/assets/css/main-style.css" as="style">
<!-- Preload JS (only necessary scripts) -->
<link rel="preload" href="frontend/assets/js/loader.js" as="script">
<!-- Favicon -->
<link rel="icon" type="image/x-icon"
	href="frontend/assets/images/icon/main/logo.svg">
<!-- bootstrap css -->
<link rel="stylesheet" href="frontend/assets/css/bootstrap.css">
<!-- custom css -->
<link rel="stylesheet" href="frontend/assets/css/main-style.css">
<!-- bootstrap icons -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>

<body>
	<!-- navigation bar -->
	<jsp:include page="/frontend/pages/header.jsp" />

	<!-- main section -->
	<section class="main-content pb-5">

		<!-- search bar -->
		<div class="search-bar container py-4" data-bs-theme="dark">
			<form class="d-flex position-relative" role="search">
				<input
					class="form-control rounded-pill shadow-none search-bar-adj ps-4 pe-6"
					type="search" placeholder="Search for products" aria-label="Search">

				<button
					class="btn h-100 rounded-pill position-absolute start-100 translate-end-x px-3 py-2"
					type="submit">
					<img src="frontend/assets/images/icon/main/search.svg" alt="search"
						height="21" style="filter: invert(1);">
				</button>
			</form>
		</div>

		<!-- main banner -->
		<div class="main-banner container col-md-12">
			<div id="carouselExampleCaptions" class="carousel slide"
				data-bs-ride="carousel">
				<div class="carousel-indicators">
					<button type="button" data-bs-target="#carouselExampleCaptions"
						data-bs-slide-to="0" class="active" aria-current="true"
						aria-label="Slide 1"></button>
					<button type="button" data-bs-target="#carouselExampleCaptions"
						data-bs-slide-to="1" aria-label="Slide 2"></button>
					<button type="button" data-bs-target="#carouselExampleCaptions"
						data-bs-slide-to="2" aria-label="Slide 3"></button>
				</div>
				<div class="carousel-inner rounded-5">
					<div class="carousel-item active">
						<img src="frontend/assets/images/banner/p5.png"
							class="banner-img w-100" alt="main banner">
						<div class="carousel-caption d-none">
							<h5>First slide label</h5>
							<p>Some representative placeholder content for the first
								slide.</p>
						</div>
					</div>
					<div class="carousel-item">
						<img src="frontend/assets/images/banner/p6.png"
							class="banner-img w-100" alt="main banner">
						<div class="carousel-caption d-none">
							<h5>Second slide label</h5>
							<p>Some representative placeholder content for the second
								slide.</p>
						</div>
					</div>

				</div>
				<button class="carousel-control-prev" type="button"
					data-bs-target="#carouselExampleCaptions" data-bs-slide="prev">
					<span class="carousel-control-prev-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Previous</span>
				</button>
				<button class="carousel-control-next" type="button"
					data-bs-target="#carouselExampleCaptions" data-bs-slide="next">
					<span class="carousel-control-next-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Next</span>
				</button>
			</div>
		</div>



		<!-- new arrivals section -->
		<div class="new-arrivals container mt-5">
			<div class="grid-container">


				<!-- loop -->

<c:forEach items="${listProduct}" var="p" varStatus="loop">

    <div class="grid-item item-2 card bg-white">
        
        <a href="/Mobiphone/product_detail?pid=${p.productId}" class="d-block">
            <img src="image?id=${p.imgId}" 
                 class="card-img card-img-top object-fit-cover"
                 style="aspect-ratio: 1/1;" 
                 alt="${p.title}">
        </a>

        <div class="card-btn-div d-flex flex-column position-absolute start-100 translate-end-x">
            <span class="card-btn btn btn-danger" data-bs-toggle="button">
                <img src="frontend/assets/images/icon/main/wishlist.svg" alt="add to wishlist">
            </span> 
            <span class="card-btn btn btn-danger" data-bs-toggle="button">
                <img src="frontend/assets/images/icon/main/cart.svg" alt="add to cart">
            </span>
        </div>

        <a href="/Mobiphone/product_detail?pid=${p.productId}" class="card-body d-flex flex-column h-100 text-decoration-none text-reset">
            
            <h5 class="card-title fw-bold mb-4 text-line-clamp-2">${p.title}</h5>
            
            <div class="mt-auto">
                <p class="card-text fw-bold fs-5 mb-0 pt-3 text-center">
                    <fmt:formatNumber value="${p.price}" pattern="#,### vnđ"/>
                </p>
                
                <p class="new-price card-text fs-8 fw-light text-center mb-4 text-decoration-line-through">
                     <fmt:formatNumber value="${p.price * 1.2}" pattern="#,### vnđ"/>
                </p>
                
                <div class="d-flex justify-content-center">
                    <p class="offer text-bg-danger rounded card-text fs-8 px-2 py-1">
                        20% off
                    </p>
                </div>
            </div>
            
        </a> </div>
    
</c:forEach>



				<!-- loop -->




				<div class="grid-item item-2 card bg-white">
					<img src="frontend/assets/images/thumb/16.png"
						class="card-img card-img-top object-fit-cover"
						style="aspect-ratio: 1/1;" alt="thumbnail-img"
						onclick="singleProductView()">
					<div
						class="card-btn-div d-flex flex-column position-absolute start-100 translate-end-x">
						<span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/wishlist.svg"
							alt="add to wishlist">
						</span> <span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/cart.svg"
							alt="add to cart">
						</span>
					</div>
					<div class="card-body" onclick="singleProductView()">
						<h5 class="card-title fw-bold mb-4">Apple iPhone 16 5G 8GM
							RAM 256GB</h5>
						<p class="card-text fw-bold fs-5 mb-0 pt-3 text-center">LKR
							189,990.00</p>
						<p
							class="new-price card-text fs-8 fw-light text-center mb-4 text-decoration-line-through">LKR
							249,990.00</p>
						<p class="offer text-bg-danger rounded card-text fs-8 px-2 py-1"
							style="width: max-content;">20% off</p>
					</div>
				</div>



				<div class="grid-item item-3 card bg-white">
					<img src="frontend/assets/images/thumb/nothing.png"
						class="card-img card-img-top object-fit-cover"
						style="aspect-ratio: 1/1;" alt="thumbnail-img">
					<div
						class="card-btn-div d-flex flex-column position-absolute start-100 translate-end-x">
						<span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/wishlist.svg"
							alt="add to wishlist">
						</span> <span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/cart.svg"
							alt="add to cart">
						</span>
					</div>
					<div class="card-body">
						<h5 class="card-title fw-bold mb-4">Nothing Phone 2a 5G 8GB
							RAM 128GB</h5>
						<p class="card-text fw-bold fs-5 mb-0 pt-3 text-center">LKR
							259,990.00</p>
						<p
							class="new-price card-text fs-8 fw-light text-center mb-4 text-decoration-line-through">LKR
							289,990.00</p>
						<p class="offer text-bg-danger rounded card-text fs-8 px-2 py-1"
							style="width: max-content;">15% off</p>
					</div>
				</div>

				<div class="grid-item item-4 card bg-white">
					<img src="frontend/assets/images/thumb/mac1.png"
						class="card-img card-img-top object-fit-cover"
						style="aspect-ratio: 1/1;" alt="thumbnail-img">
					<div
						class="card-btn-div d-flex flex-column position-absolute start-100 translate-end-x">
						<span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/wishlist.svg"
							alt="add to wishlist">
						</span> <span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/cart.svg"
							alt="add to cart">
						</span>
					</div>
					<div class="card-body">
						<h5 class="card-title fw-bold mb-4">Macbook Pro M3 16GB RAM
							256GB</h5>
						<p class="card-text fw-bold fs-5 mb-0 pt-3 text-center">LKR
							261,990.00</p>
						<p
							class="new-price card-text fs-8 fw-light text-center mb-4 text-decoration-line-through">LKR
							279,990.00</p>
						<p class="offer text-bg-danger rounded card-text fs-8 px-2 py-1"
							style="width: max-content;">8% off</p>
					</div>
				</div>

				<div class="grid-item item-5 card bg-white">
					<img src="frontend/assets/images/thumb/oneplus.png"
						class="card-img card-img-top object-fit-cover"
						style="aspect-ratio: 1/1;" alt="thumbnail-img">
					<div
						class="card-btn-div d-flex flex-column position-absolute start-100 translate-end-x">
						<span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/wishlist.svg"
							alt="add to wishlist">
						</span> <span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/cart.svg"
							alt="add to cart">
						</span>
					</div>
					<div class="card-body">
						<h5 class="card-title fw-bold mb-4">OnePlus 12 5G 12GB RAM
							256GB</h5>
						<p class="card-text fw-bold fs-5 mb-0 pt-3 text-center">LKR
							379,990.00</p>
						<p
							class="new-price card-text fs-8 fw-light text-center mb-4 invisible text-decoration-line-through">
						</p>
						<p
							class="offer text-bg-danger rounded card-text fs-8 px-2 py-1 invisible"
							style="width: max-content;"></p>
					</div>
				</div>

				<div class="grid-item item-6 card bg-white">
					<img src="frontend/assets/images/thumb/max.png"
						class="card-img card-img-top object-fit-cover"
						style="aspect-ratio: 1/1;" alt="thumbnail-img">
					<div
						class="card-btn-div d-flex flex-column position-absolute start-100 translate-end-x">
						<span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/wishlist.svg"
							alt="add to wishlist">
						</span> <span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/cart.svg"
							alt="add to cart">
						</span>
					</div>
					<div class="card-body">
						<h5 class="card-title fw-bold mb-4">Aplle Airpod Max Noise
							Cancellation</h5>
						<p class="card-text fw-bold fs-5 mb-0 pt-3 text-center">LKR
							329,990.00</p>
						<p
							class="new-price card-text fs-8 fw-light text-center mb-4 invisible text-decoration-line-through">
						</p>
						<p
							class="offer text-bg-danger rounded card-text fs-8 px-2 py-1 invisible"
							style="width: max-content;"></p>
					</div>
				</div>

				<div class="grid-item item-7 card bg-white">
					<img src="frontend/assets/images/thumb/zte-nubia-neo.jpeg"
						class="card-img card-img-top object-fit-cover"
						style="aspect-ratio: 1/1;" alt="thumbnail-img">
					<div
						class="card-btn-div d-flex flex-column position-absolute start-100 translate-end-x">
						<span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/wishlist.svg"
							alt="add to wishlist">
						</span> <span class="card-btn btn btn-danger" data-bs-toggle="button">
							<img src="frontend/assets/images/icon/main/cart.svg"
							alt="add to cart">
						</span>
					</div>
					<div class="card-body">
						<h5 class="card-title fw-bold mb-4">ZTE Nubia Neo 5G 8GB RAM
							256GB</h5>
						<p class="card-text fw-bold fs-5 mb-0 pt-3 text-center">LKR
							73,990.00</p>
						<p
							class="new-price card-text fs-8 fw-light text-center mb-4 invisible text-decoration-line-through">
						</p>
						<p
							class="offer text-bg-danger rounded card-text fs-8 px-2 py-1 invisible"
							style="width: max-content;"></p>
					</div>
				</div>

			</div>
		</div>
		<br>
		<br>










		<!-- view more button -->
		<div class="container col-md-12 mt-5">
			<button type="button" class="btn btn-custom w-100 br-15">
				View more <span><img
					src="frontend/assets/images/icon/other/down.svg" height="20"
					alt="down-arrow"></span>
			</button>
		</div>
	</section>


	<jsp:include page="/frontend/pages/footer.jsp" />
	<!-- bootstrap js -->
	<script src="frontend/assets/js/bootstrap.bundle.js"></script>
	<!-- custom js -->
	<script src="frontend/assets/js/main-script.js"></script>

	<!-- loader js -->
	<script src="frontend/assets/js/loader.js"></script>

	<!-- scroll smoother -->
	<script src="https://unpkg.com/lenis@1.1.19/dist/lenis.min.js"></script>
	<script src="frontend/assets/js/smoothscroll.js"></script>
</body>

</html>

