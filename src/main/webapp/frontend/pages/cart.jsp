<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ hàng | New Tech</title>

    <link rel="stylesheet" href="frontend/assets/css/bootstrap.css">
    <link rel="stylesheet" href="frontend/assets/css/main-style.css">
    <link rel="shortcut icon" href="frontend/assets/images/icon/main/logo.svg" type="image/x-icon">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>

<body>
    <jsp:include page="/frontend/pages/header.jsp" />

    <section class="main-content pb-5">

        <div class="search-bar container py-4" data-bs-theme="dark">
            <form class="d-flex position-relative" role="search">
                <input class="form-control rounded-pill shadow-none search-bar-adj ps-4 pe-6"
                    type="search" placeholder="Tìm kiếm sản phẩm..." aria-label="Search">

                <button class="btn h-100 rounded-pill position-absolute start-100 translate-end-x px-3 py-2"
                    type="submit">
                    <img src="frontend/assets/images/icon/main/search.svg" alt="search"
                        height="21" style="filter: invert(1);">
                </button>
            </form>
        </div>

        <div class="container mt-5">
            <h1 class="fw-bold text-muted text-uppercase fs-1">Giỏ Hàng</h1>

            <c:if test="${empty sessionScope.cart}">
                <div class="text-center py-5">
                    <i class="bi bi-cart-x display-1 text-muted"></i>
                    <p class="mt-3 text-muted">Giỏ hàng của bạn đang trống</p>
                    <a href="home" class="btn btn-outline-dark rounded-pill px-4">Tiếp tục mua sắm</a>
                </div>
            </c:if>

            <c:if test="${not empty sessionScope.cart}">
                
                <c:set var="grandTotal" value="0" />

                <div class="row">
                    <div class="col-lg-6">
                        <div class="cart-items-div">

                            <c:forEach items="${sessionScope.cart.values()}" var="item">
                                
                                <c:set var="grandTotal" value="${grandTotal + item.totalPrice}" />

                                <div class="cart-item card rounded-4 border-0 p-2 mb-2 mx-0 shadow-sm">
                                    <div class="row align-items-center">
                                        <div class="col-3 col-md-3 col-lg-3">
                                            <img src="${pageContext.request.contextPath}/image?id=${item.product.imgId}"
                                                class="img-fluid rounded-3"
                                                style="aspect-ratio: 1/1; object-fit: contain;"
                                                alt="${item.product.title}">
                                        </div>
                                        <div class="col-9 col-md-9 col-lg-9 ps-3">
                                            <h6 class="card-title fw-bold mb-1 text-truncate">${item.product.title}</h6>

                                            <div class="d-flex justify-content-between align-items-center mb-2">
                                                <span class="text-muted small"> 
                                                    Đơn giá: <fmt:formatNumber value="${item.product.price}" pattern="#,### vnđ" />
                                                </span>

                                                <div class="btn-group" role="group">
                                                    <button type="button" onclick="updateQuantity(-1)" class="btn btn-light btn-sm rounded-start-pill border px-2">-</button>
                                                    <button type="button" class="btn btn-light btn-sm border-top border-bottom bg-white" disabled style="width: 40px;">${item.quantity}</button>
                                                    <button type="button" onclick="updateQuantity(1)" class="btn btn-light btn-sm rounded-end-pill border px-2">+</button>
                                                </div>
                                            </div>

                                            <hr class="my-1 border-light">

                                            <div class="d-flex justify-content-between align-items-center mt-2">
                                                <a href="${pageContext.request.contextPath}/remove-cart?pid=${item.product.productId}"
                                                    class="text-danger text-decoration-none small"> 
                                                    <i class="bi bi-trash"></i> Xóa
                                                </a>

                                                <div class="text-end">
                                                    <span class="small text-muted me-1">Thành tiền:</span> 
                                                    <span class="fw-bold text-danger fs-6"> 
                                                        <fmt:formatNumber value="${item.totalPrice}" pattern="#,### vnđ" />
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>

                        </div>
                    </div>

                    <div class="col-lg-6 border-0 rounded-4 mt-4 mt-lg-0">
                        <div class="cart-summary-div card pt-3 px-4 pb-4 br-15 border-0 shadow-sm sticky-top" style="top: 100px;">
                            <h5 class="fw-bold mb-4">Tóm tắt đơn hàng</h5>
                            
                            <div class="d-flex justify-content-between mb-2">
                                <p class="text-muted mb-0">Tạm tính</p>
                                <p class="fw-bold mb-0">
                                    <fmt:formatNumber value="${grandTotal}" pattern="#,### vnđ" />
                                </p>
                            </div>
                            
                            <div class="d-flex justify-content-between mb-3">
                                <p class="text-muted mb-0">Phí vận chuyển</p>
                                <p class="text-success mb-0">Miễn phí</p>
                            </div>
                            
                            <hr class="my-2">
                            
                            <div class="d-flex justify-content-between align-items-center mt-3">
                                <h5 class="fw-bold mb-0">Tổng cộng</h5>
                                <h4 class="fw-bold text-danger mb-0">
                                    <fmt:formatNumber value="${grandTotal}" pattern="#,### vnđ" />
                                </h4>
                            </div>

                            <a href="#" class="btn btn-dark w-100 rounded-pill py-3 mt-4 fw-bold text-uppercase btn-grad">
                                Thanh Toán Ngay <i class="bi bi-arrow-right ms-2"></i>
                            </a>
                            
                            <a href="home" class="d-block text-center mt-3 text-muted text-decoration-none small">
                                <i class="bi bi-arrow-left"></i> Tiếp tục mua sắm
                            </a>
                        </div>
                    </div>
                </div>
            </c:if>
        </div>
    </section>

    <jsp:include page="/frontend/pages/footer.jsp" />

    <script src="frontend/assets/js/bootstrap.bundle.js"></script>
    <script src="frontend/assets/js/main-script.js"></script>
    <script src="frontend/assets/js/loader.js"></script>
    <script src="https://unpkg.com/lenis@1.1.19/dist/lenis.min.js"></script>
    <script src="frontend/assets/js/smoothscroll.js"></script>
</body>

</html>