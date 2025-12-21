<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>New Tech Online Store</title>

    <!-- bootstrap css -->
    <link rel="stylesheet" href="frontend/assets/css/bootstrap.css">
    <!-- custom css -->
    <link rel="stylesheet" href="frontend/assets/css/main-style.css">
    <link rel="stylesheet" href="frontend/assets/css/singleproductview-style.css">
    <!-- favicon -->
    <link rel="shortcut icon" href="frontend/assets/images/icon/main/logo.svg" type="image/x-icon">
    <!-- bootstrap icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>

<body>
    <!-- navigation bar -->
	<jsp:include page="/frontend/pages/header.jsp" />

    <!-- main section -->
    <section class="main-content pb-5">

        <!-- search bar -->
        <div class="search-bar container py-4" data-bs-theme="dark">
            <form class="d-flex position-relative" role="search">
                <input class="form-control rounded-pill shadow-none search-bar-adj ps-4 pe-6" type="search"
                    placeholder="Tìm kiếm sản phẩm" aria-label="Search">

                <button class="btn h-100 rounded-pill position-absolute start-100 translate-end-x px-3 py-2"
                    type="submit">
                    <img src="frontend/assets/images/icon/main/search.svg" alt="search" height="21" style="filter: invert(1);">
                </button>
            </form>
        </div>


<div class="position-fixed bottom-0 end-0 p-3" style="z-index: 11">
  <div id="liveToast" class="toast align-items-center text-white bg-success border-0" role="alert" aria-live="assertive" aria-atomic="true">
    <div class="d-flex">
      <div class="toast-body">
        <i class="bi bi-check-circle-fill me-2"></i> Đã thêm vào giỏ hàng!
      </div>
      <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
    </div>
  </div>
</div>



        <!-- content -->
        <div class="container">
        
        
        
        <div class="container mt-5 mb-5">
    <div class="bg-white p-4 rounded-5 shadow-sm"> <div class="row">
            
            <div class="col-md-6 d-flex align-items-center justify-content-center bg-light rounded-4 overflow-hidden">
                <div class="product-image w-100">
                    <img src="${pageContext.request.contextPath}/image?id=${detail.imgId}"
                         class="d-block w-100"
                         style="aspect-ratio: 1/1; object-fit: contain;" 
                         alt="${detail.title}">
                </div>
            </div>

            <div class="col-md-6 mt-4 mt-md-0">
                <div class="product-card d-flex flex-column h-100 p-xxl-4">
                    
                    <h2 class="fw-bold mb-2">${detail.title}</h2>
                    
                    <div class="d-flex align-items-center gap-3 mb-3">
                        <span class="badge bg-primary bg-opacity-10 text-primary px-3 py-2 rounded-pill">
                            ${detail.type}
                        </span>
                        <span class="text-success fw-medium small">
                            <i class="bi bi-check-circle-fill"></i> Còn hàng
                        </span>
                    </div>

                    <div class="mb-4">
                        <span class="fs-2 fw-bold text-danger me-2">
                            <fmt:formatNumber value="${detail.price}" pattern="#,### vnđ"/>
                        </span>
                        <span class="text-decoration-line-through text-muted fs-6">
                            <fmt:formatNumber value="${detail.price * 1.2}" pattern="#,### vnđ"/>
                        </span>
                    </div>
        

                

                 <!--    <div class="d-flex flex-wrap gap-2 mt-auto">
                        <button type="button" class="btn btn-dark rounded-pill px-4 py-2 flex-grow-1">
                            <i class="bi bi-cart-plus me-2"></i> Thêm vào giỏ
                        </button>

                        <button type="button" class="btn btn-danger rounded-pill px-4 py-2 flex-grow-1 btn-grad">
                            Mua ngay
                        </button>

                        <button type="button" class="btn btn-outline-secondary rounded-circle p-2" style="width: 45px; height: 45px;">
                            <i class="bi bi-heart"></i> </button>
                    </div> -->
                    
                    
                    
                    <!--  -->
                    <form id="addToCartForm" onsubmit="addToCartAJAX(event)">
    
    <input type="hidden" name="pid" value="${detail.productId}">

    <div class="d-flex align-items-center mb-4">
        <span class="me-3 fw-medium">Số lượng:</span>
        <div class="btn-group" role="group">
            <button type="button" onclick="updateQuantity(-1)" class="btn btn-outline-secondary btn-sm px-3 border-end-0 rounded-start-pill">-</button>
            
            <input type="number" id="qtyInput" name="quantity" value="1" min="1" 
                   class="btn btn-outline-secondary btn-sm border-start-0 border-end-0 fw-bold text-center" 
                   style="width: 50px; background: #fff; color: #000;">
            
            <button type="button" onclick="updateQuantity(1)" class="btn btn-outline-secondary btn-sm px-3 border-start-0 rounded-end-pill">+</button>
        </div>
    </div>

    <div class="d-flex flex-wrap gap-2 mt-auto">
        <button type="submit" class="btn btn-dark rounded-pill px-4 py-2 flex-grow-1">
            <i class="bi bi-cart-plus me-2"></i> Thêm vào giỏ
        </button>

        <button type="button" class="btn btn-danger rounded-pill px-4 py-2 flex-grow-1 btn-grad">
            Mua ngay
        </button>

        <button type="button" class="btn btn-outline-secondary rounded-circle p-2" style="width: 45px; height: 45px;">
            <i class="bi bi-heart"></i>
        </button>
    </div>
</form>
                    <!--  -->

                </div>
            </div>
        </div>
    </div>
</div>
        
        
       

            <!-- accordin -->
            <div class="container bg-white p-4 rounded-5 mt-4">
                <div class="row">
                    <div class="accordion" id="accordionPanelsStayOpenExample">
                        <div class="accordion-item border-0 rounded-0">
                            <h2 class="accordion-header">
                                <button
                                    class="accordion-button fs-5 text-black rounded-0 shadow-none bg-transparent fw-bold"
                                    type="button" data-bs-toggle="collapse" data-bs-target="#panelsStayOpen-collapseOne"
                                    aria-expanded="true" aria-controls="panelsStayOpen-collapseOne">
                                    Product Details
                                </button>
                            </h2>
                            <div id="panelsStayOpen-collapseOne" class="accordion-collapse collapse show">
                                <div class="accordion-body">
                                    Lorem, ipsum dolor sit amet consectetur adipisicing elit. Consectetur similique
                                    necessitatibus non alias quaerat voluptas animi illo quasi vitae voluptatum
                                    laboriosam reprehenderit expedita ea dolorum consequatur, odio delectus, numquam
                                    eaque.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item border-0 rounded-0 border-top">
                            <h2 class="accordion-header">
                                <button
                                    class="accordion-button fs-5 text-black rounded-0 shadow-none bg-transparent fw-bold collapsed"
                                    type="button" data-bs-toggle="collapse" data-bs-target="#panelsStayOpen-collapseTwo"
                                    aria-expanded="false" aria-controls="panelsStayOpen-collapseTwo">
                                    Ratings & Reviews
                                </button>
                            </h2>
                            <div id="panelsStayOpen-collapseTwo" class="accordion-collapse collapse">
                                <div class="accordion-body">
                                    <div class="ratings">
                                        <div class="rating">
                                            <div class="rating-stars">
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-fill"></i>

                                                <span class="rating-num">5.0</span>

                                                <span class="rating-count">(5 Ratings)</span>
                                            </div>
                                        </div>
                                        <div class="rating">
                                            <div class="rating-stars">
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star"></i>

                                                <span class="rating-num">4.0</span>

                                                <span class="rating-count">(11 Ratings)</span>
                                            </div>
                                        </div>
                                        <div class="rating">
                                            <div class="rating-stars">
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star"></i>
                                                <i class="bi bi-star"></i>
                                                <span class="rating-num">3.0</span>
                                                <span class="rating-count">(8 Ratings)</span>
                                            </div>
                                        </div>
                                        <div class="rating">
                                            <div class="rating-stars">
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star"></i>
                                                <i class="bi bi-star"></i>
                                                <i class="bi bi-star"></i>
                                                <span class="rating-num">2.0</span>
                                                <span class="rating-count">(4 Ratings)</span>
                                            </div>
                                        </div>
                                        <div class="rating">
                                            <div class="rating-stars">
                                                <i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star"></i>
                                                <i class="bi bi-star"></i>
                                                <i class="bi bi-star"></i>
                                                <i class="bi bi-star"></i>
                                                <span class="rating-num">1.0</span>
                                                <span class="rating-count">(2 Ratings)</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item border-0 rounded-0 border-top">
                            <h2 class="accordion-header">
                                <button
                                    class="accordion-button fs-5 text-black rounded-0 shadow-none bg-transparent fw-bold collapsed"
                                    type="button" data-bs-toggle="collapse"
                                    data-bs-target="#panelsStayOpen-collapseThree" aria-expanded="false"
                                    aria-controls="panelsStayOpen-collapseThree">
                                    FAQ
                                </button>
                            </h2>
                            <div id="panelsStayOpen-collapseThree" class="accordion-collapse collapse">
                                <div class="accordion-body">
                                    Lorem, ipsum dolor sit amet consectetur adipisicing elit. Consectetur similique
                                    necessitatibus non alias quaerat voluptas animi illo quasi vitae voluptatum
                                    laboriosam reprehenderit expedita ea dolorum consequatur, odio delectus, numquam
                                    eaque.
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- similar products -->
            <div class="rounded-5 mt-4">
                <div class="row mt-5 mb-2">
                    <div class="col-md-12 mt-4">
                        <h2 class="fw-bold text-muted text-uppercase">
                            Similar Products
                            <!-- <i class="bi bi-arrow-right"></i> -->
                        </h2>
                    </div>
                </div>
                <div class="row">
                    <div class="new-container col-12">
                        <div class="grid-container">

                            <div class="grid-item item-4 card bg-white">
                                <img src="frontend/assets/images/thumb/mac1.png" class="card-img card-img-top object-fit-cover"
                                    style="aspect-ratio: 1/1;" alt="thumbnail-img">
                                <div class="card-btn-div d-flex flex-column position-absolute start-100 translate-end-x">
                                    <span class="card-btn btn btn-danger" data-bs-toggle="button">
                                        <img src="frontend/assets/images/icon/main/wishlist.svg" alt="add to wishlist">
                                    </span>
                                    <span class="card-btn btn btn-danger" data-bs-toggle="button">
                                        <img src="frontend/assets/images/icon/main/cart.svg" alt="add to cart">
                                    </span>
                                </div>
                                <div class="card-body">
                                    <h5 class="card-title fw-bold mb-4">Macbook Pro M3 16GB RAM 256GB</h5>
                                    <p class="card-text fw-bold fs-5 mb-0 pt-3 text-center">LKR 261,990.00</p>
                                    <p class="new-price card-text fs-8 fw-light text-center mb-4 text-decoration-line-through">LKR
                                        279,990.00</p>
                                    <p class="offer text-bg-danger rounded card-text fs-8 px-2 py-1" style="width: max-content;">8%
                                        off</p>
                                </div>
                            </div>

                            <div class="grid-item item-2 card bg-white">
                                <img src="frontend/assets/images/thumb/psuedo.png" class="card-img card-img-top object-fit-cover"
                                    style="aspect-ratio: 1/1;" alt="thumbnail-img">
                                <div
                                    class="card-btn-div d-flex flex-column position-absolute start-100 translate-end-x">
                                    <span class="card-btn btn btn-danger" data-bs-toggle="button">
                                        <img src="frontend/assets/images/icon/main/wishlist.svg" alt="add to wishlist">
                                    </span>
                                    <span class="card-btn btn btn-danger" data-bs-toggle="button">
                                        <img src="frontend/assets/images/icon/main/cart.svg" alt="add to cart">
                                    </span>
                                </div>
                                <div class="card-body">
                                    <h5 class="card-title fw-bold mb-4">Product Name</h5>
                                    <p class="card-text fw-bold fs-5 mb-0 pt-3 text-center">LKR XXX,XXX.XX</p>
                                    <p
                                        class="new-price card-text fs-8 fw-light text-center mb-4 text-decoration-line-through">
                                        LKR
                                        XXX,XXX.XX</p>
                                    <p class="offer text-bg-danger rounded card-text fs-8 px-2 py-1 d-none"
                                        style="width: max-content;">15%
                                        off</p>
                                </div>
                            </div>

                          

                            <div class="grid-item item-2 card bg-white">
                                <img src="frontend/assets/images/thumb/psuedo.png" class="card-img card-img-top object-fit-cover"
                                    style="aspect-ratio: 1/1;" alt="thumbnail-img">
                                <div
                                    class="card-btn-div d-flex flex-column position-absolute start-100 translate-end-x">
                                    <span class="card-btn btn btn-danger" data-bs-toggle="button">
                                        <img src="frontend/assets/images/icon/main/wishlist.svg" alt="add to wishlist">
                                    </span>
                                    <span class="card-btn btn btn-danger" data-bs-toggle="button">
                                        <img src="frontend/assets/images/icon/main/cart.svg" alt="add to cart">
                                    </span>
                                </div>
                                <div class="card-body">
                                    <h5 class="card-title fw-bold mb-4">Product Name</h5>
                                    <p class="card-text fw-bold fs-5 mb-0 pt-3 text-center">LKR XXX,XXX.XX</p>
                                    <p
                                        class="new-price card-text fs-8 fw-light text-center mb-4 text-decoration-line-through">
                                        LKR
                                        XXX,XXX.XX</p>
                                    <p class="offer text-bg-danger rounded card-text fs-8 px-2 py-1 d-none"
                                        style="width: max-content;">15%
                                        off</p>
                                </div>
                            </div>

                            <div class="grid-item item-2 card bg-white">
                                <img src="frontend/assets/images/thumb/psuedo.png" class="card-img card-img-top object-fit-cover"
                                    style="aspect-ratio: 1/1;" alt="thumbnail-img">
                                <div
                                    class="card-btn-div d-flex flex-column position-absolute start-100 translate-end-x">
                                    <span class="card-btn btn btn-danger" data-bs-toggle="button">
                                        <img src="frontend/assets/images/icon/main/wishlist.svg" alt="add to wishlist">
                                    </span>
                                    <span class="card-btn btn btn-danger" data-bs-toggle="button">
                                        <img src="frontend/assets/images/icon/main/cart.svg" alt="add to cart">
                                    </span>
                                </div>
                                <div class="card-body">
                                    <h5 class="card-title fw-bold mb-4">Product Name</h5>
                                    <p class="card-text fw-bold fs-5 mb-0 pt-3 text-center">LKR XXX,XXX.XX</p>
                                    <p
                                        class="new-price card-text fs-8 fw-light text-center mb-4 text-decoration-line-through">
                                        LKR
                                        XXX,XXX.XX</p>
                                    <p class="offer text-bg-danger rounded card-text fs-8 px-2 py-1 d-none"
                                        style="width: max-content;">15%
                                        off</p>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </div>

    </section>

    <!-- footer section -->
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
    
    <script>


    // 2. Hàm Thêm vào giỏ hàng bằng AJAX
    function addToCartAJAX(event) {
        event.preventDefault(); // Chặn load lại trang
        const form = document.getElementById('addToCartForm');
        const formData = new FormData(form);

        // Dùng contextPath để đường dẫn luôn đúng
        fetch('${pageContext.request.contextPath}/add-to-cart', {
            method: 'POST',
            body: new URLSearchParams(formData)
        })
        .then(response => response.text())
        .then(totalItems => {
            // Cập nhật số trên icon Cart (cả Desktop và Mobile)
            const badges = document.querySelectorAll('.cart-badge');
            
            badges.forEach(badge => {
                badge.innerText = totalItems; 
                badge.classList.remove('d-none'); // Hiện badge lên
            });

            // Hiện thông báo (Toast) thành công
            const toastElement = document.getElementById('liveToast');
            const toast = new bootstrap.Toast(toastElement);
            toast.show();
        })
        .catch(error => {
            console.error('Lỗi:', error);
            alert("Có lỗi xảy ra khi thêm vào giỏ hàng!");
        });
    }
</script>
</body>	

</html>