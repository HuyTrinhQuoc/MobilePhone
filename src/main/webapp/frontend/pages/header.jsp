<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<div class="loader-div">
    <div class="loader"></div>
</div>

<nav class="navbar-custom navbar navbar-expand-lg navbar-dark sticky-top ">
    <div class="container pt-2 pb-1">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">
            <img src="frontend/assets/images/icon/main/logo.svg" class="me-1" alt="LOGO" height="30" class="d-inline-block align-text-top">
            NEW TECH
        </a>

        <button class="navbar-toggler shadow-none p-0" type="button" data-bs-toggle="offcanvas"
            data-bs-target="#offcanvasDarkNavbar" aria-controls="offcanvasDarkNavbar"
            aria-label="Toggle navigation">
            <span class="btn btn-dark fs-7">MENU</span>
        </button>

        <div class="offcanvas offcanvas-custom offcanvas-end text-bg-dark" tabindex="-1" id="offcanvasDarkNavbar"
            aria-labelledby="offcanvasDarkNavbarLabel">

            <div class="offcanvas-header">
                <h5 class="offcanvas-title text-uppercase fw-bold fs-3" id="offcanvasDarkNavbarLabel">Menu</h5>
                <button type="button" class="btn-close btn-close-black shadow-none" data-bs-dismiss="offcanvas"
                    aria-label="Close"></button>
            </div>

            <div class="offcanvas-body nav-underline">
                <ul class="navbar-nav m-auto mb-2 mb-lg-0 gap-4 fs-7">
                    <li class="nav-item">
                        <a class="nav-link text-uppercase" href="${pageContext.request.contextPath}/home">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-uppercase" href="${pageContext.request.contextPath}/new">New</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-uppercase" href="${pageContext.request.contextPath}/shop">Shop</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-uppercase" href="${pageContext.request.contextPath}/brands">Brands</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-uppercase" href="${pageContext.request.contextPath}/login">Log in</a>
                    </li>

                    <li class="nav-item d-lg-none">
                        <a class="nav-link text-uppercase" href="${pageContext.request.contextPath}/wishlist">Wish List</a>
                    </li>
                    
                    <li class="nav-item d-lg-none">
                        <a href="${pageContext.request.contextPath}/cart" class="btn position-relative text-white">
                            <i class="bi bi-cart"></i> Cart
                            
                            <span class="cart-badge position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger ${sessionScope.totalProduct > 0 ? '' : 'd-none'}">
                                ${sessionScope.totalProduct}
                            </span>
                        </a>
                    </li>
                    
                    <li class="nav-item d-lg-none">
                        <a class="nav-link text-uppercase" href="${pageContext.request.contextPath}/profile">Profile</a>
                    </li>
                </ul>
                
                <div class="d-flex align-items-center gap-2">
                    <a class="btn border-0 d-none d-lg-block position-relative" href="${pageContext.request.contextPath}/wishlist">
                        <img src="frontend/assets/images/icon/main/wishlist.svg" alt="wishlist" height="20" style="filter: invert(1);">
                        </a>
                    
                    <a class="btn border-0 d-none d-lg-block position-relative" href="${pageContext.request.contextPath}/cart">
                        <img src="frontend/assets/images/icon/main/cart.svg" alt="cart" height="20" style="filter: invert(1);">
                        
                        <span class="cart-badge position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger ${sessionScope.totalCartItems > 0 ? '' : 'd-none'}">
                            ${sessionScope.totalCartItems}
                        </span>
                    </a>
                    
                    <a class="btn border-0 d-none d-lg-block position-relative" href="${pageContext.request.contextPath}/profile">
                        <img src="frontend/assets/images/icon/main/profile.svg" alt="profile" height="20" style="filter: invert(1);">
                    </a>
                </div>
            </div>
        </div>
    </div>
</nav>