<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">

<head>
    <title>Brands | New Tech</title>
    <!-- Required meta tags -->
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />

    <!-- Bootstrap CSS v5.2.1 -->
    <link href="frontend/assets/css/bootstrap.css" rel="stylesheet">
    <!-- custom css -->
    <link href="frontend/assets/css/main-style.css" rel="stylesheet">
    <link href="frontend/assets/css/brands-style.css" rel="stylesheet">
    <!-- favicon -->
    <link rel="shortcut icon" href="frontend/assets/images/icon/main/logo.svg" type="image/x-icon">
    <!-- bootstrap icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>

<body>
      <!-- navigation bar -->
	<jsp:include page="/frontend/pages/header.jsp" />

    <!-- main section -->
    <main class="main-content">

        <!-- search bar -->
        <div class="search-bar container py-4" data-bs-theme="dark">
            <form class="d-flex position-relative" role="search">
                <input class="form-control rounded-pill shadow-none search-bar-adj ps-4 pe-6" type="search"
                    placeholder="Search Brands" aria-label="Search">

                <button class="btn h-100 rounded-pill position-absolute start-100 translate-end-x px-3 py-2"
                    type="submit">
                    <img src="frontend/assets/images/icon/main/search.svg" alt="search" height="21"
                        style="filter: invert(1);">
                </button>
            </form>
        </div>

        <!-- brands section -->
        <div class="brands container py-5">
            <div class="grid-container">

                <div class="item-1 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Apple</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-2 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Samsung</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-3 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Oneplus</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-4 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Google</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-5 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Sony</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-6 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Vivo</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-7 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Honor</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-8 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Motorola</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-9 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Xiomi</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-10 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Nokia</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-11 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Huawei</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-12 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Nothing</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-13 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Oppo</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-14 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Realme</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

                <div class="item-15 card text-white position-relative">
                    <div class="card-img-overlay d-flex flex-column justify-content-center align-items-center">
                        <h5 class="card-title fs-3">Asus</h5>
                        <p
                            class="card-text text-opacity-50 fs-8 position-absolute top-100 start-0 translate-middle-y px-4 pb-5">
                            <small>last updated 4 mins ago</small>
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </main>

    <!-- footer section -->
    <footer class="footer container text-light mt-5">
        <!-- links -->
        <div class="links-div row mb-5">
            <div class="col-lg-3 col-md-6 pt-5">
                <h6 class="text-uppercase fw-bold fs-7 ">HOME</h6>
                <div class="list-group text-break">
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">Search</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">Brands</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">New Arrivals</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">Trending</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">For You</a>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 pt-5">
                <h6 class="text-uppercase fw-bold fs-7 ">Account</h6>
                <div class="list-group text-break">
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">Register</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">My Profile</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">Wish List</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">Cart</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">Orders</a>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 pt-5">
                <h6 class="text-uppercase fw-bold fs-7 ">Discover</h6>
                <div class="list-group text-break">
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">New Arrivals</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">Brands</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">Shop</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">Contact Us</a>
                    <a href="#" class="list-group-item list-group-item-action fs-7 fw-light">About Us</a>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 pt-5">
                <h6 class="text-uppercase fw-bold fs-7 ">New Tech (PVT) LTD</h6>
                <div class="list-group text-break">
                    <a class="list-group-item list-group-item-action fs-7 fw-light"
                        href="#">newtechonlinestore@gmail.com</a>
                    <a class="list-group-item list-group-item-action fs-7 fw-light" href="#">011 2345 678</a>
                </div>
            </div>
        </div>

        <!-- socails -->
        <div class="socials-div row d-flex justify-content-center">
            <h6 class="text-uppercase fw-bold fs-7 text-center mt-4">Connect With Us On</h6>
            <div class="btn-group col-sm-12 col-md-8 col-lg-5 col-xl-4" role="group">
                <button type="button" class="btn btn-light btn-sm rounded-pill me-2">
                    <a href="" class="text-reset"><i class="bi bi-envelope-fill"></i></a>
                </button>
                <button type="button" class="btn btn-light btn-sm rounded-pill me-2">
                    <a href="" class="text-reset"><i class="bi bi-facebook"></i></a>
                </button>
                <button type="button" class="btn btn-light btn-sm rounded-pill me-2">
                    <a href="" class="text-reset"><i class="bi bi-messenger"></i></a>
                </button>
                <button type="button" class="btn btn-light btn-sm rounded-pill me-2">
                    <a href="" class="text-reset"><i class="bi bi-instagram"></i></a>
                </button>
                <button type="button" class="btn btn-light btn-sm rounded-pill me-2">
                    <a href="" class="text-reset"><i class="bi bi-whatsapp"></i></a>
                </button>
                <button type="button" class="btn btn-light btn-sm rounded-pill me-2">
                    <a href="" class="text-reset"><i class="bi bi-linkedin "></i></a>
                </button>
                <button type="button" class="btn btn-light btn-sm rounded-pill">
                    <a href="" class="text-reset"><i class="bi bi-telephone-fill"></i></a>
                </button>
            </div>
        </div>

        <!-- payments -->
        <div class="row">
            <div class=" col-sm-12 col-md-12 col-lg-9 col-xl-8" style="height: 35px;"></div>
            <div class="payments-div col-sm-12 col-md-12 col-lg-3 col-xl-4 d-flex align-items-center 
                        justify-content-center justify-content-lg-end mt-4 mt-lg-0 gap-3 translate-end-y">
                <img src="frontend/assets/images/payment/visa.svg" style="height: 21px;" alt="visa">
                <img src="frontend/assets/images/payment/mastercard.svg" style="height: 32px;" alt="mastercard">
                <img src="frontend/assets/images/payment/americanexpress.svg" style="height: 35px;" alt="american express">
                <img src="frontend/assets/images/payment/googlepay.svg" style="height: 35px;" alt="google pay">
            </div>
        </div>

        <!-- copyrights -->
        <div class="copyrights-div">
            <hr>
            <p class="text-center text-light-emphasis fs-7">Copyright &copy; 2022 New Tech
                (PVT) LTD. All rights reserved.
            </p>
        </div>
    </footer>

    <!-- Bootstrap JavaScript Libraries -->
    <script src="frontend/assets/js/bootstrap.bundle.js" crossorigin=" anonymous"></script>

    <!-- loader js -->
    <script src="frontend/assets/js/loader.js"></script>

    <!-- scroll smoother -->
    <script src="https://unpkg.com/lenis@1.1.19/dist/lenis.min.js"></script>
    <script src="frontend/assets/js/smoothscroll.js"></script>
</body>

</html>