<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!doctype html>
<html lang="en">

<head>
    <title>Log in | Register</title>
    <!-- Required meta tags -->
    <meta charset="utf-8" />
    <!-- Bootstrap CSS v5.2.1 -->
    <link href="frontend/assets/css/bootstrap.css" rel="stylesheet">
    <!-- custom css -->
    <link href="frontend/assets/css/main-style.css" rel="stylesheet">
    <link href="frontend/assets/css/login-style.css" rel="stylesheet">
    <!-- favicon -->
    <link rel="shortcut icon" href="frontend/assets/images/icon/main/logo.svg" type="image/x-icon">
    <!-- bootstrap icons -->
        <link rel="preload" href="frontend/assets/css/main-style.css" as="style">
    <!-- Preload JS (only necessary scripts) -->
    <link rel="preload" href="frontend/assets/js/loader.js" as="script">
    <!-- Favicon -->
    <link rel="icon" type="image/x-icon" href="frontend/assets/images/icon/main/logo.svg">
    <!-- bootstrap css -->
    <link rel="stylesheet" href="frontend/assets/css/bootstrap.css">
    <!-- custom css -->
    <link rel="stylesheet" href="frontend/assets/css/main-style.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>

<body>
<jsp:include page="/frontend/pages/header.jsp" />

    <!-- main section -->
    <main class="main-content">
<c:if test="${not empty mess}">
    <div class="alert alert-${not empty alertType ? alertType : 'danger'} text-center m-2" style="font-size: 0.9rem;">
        ${mess}
    </div>
</c:if>
        <div class="container d-flex align-items-center justify-content-center min-vh-100">
            <div class="login-card d-flex flex-column position-relative" style="min-height: 500px;max-width: 530px;">

                <div class="login-top-bg-1 row m-0 position-relative">
                    <div class="login-top-btn-bg-1 col" id="loginBtn_bg"></div>
                    <div class="login-top-btn-bg-2 col br-custom-bg" id="registerBtn_bg"></div>
                </div>

                <div class="login-top-bg-2 row m-0 position-absolute">
                    <div onclick="showLoginForm()" class="login-top-btn-1 col br-custom-1 fs-6 fs-sm-5" id="loginBtn">
                        Đăng Nhập
                    </div>
                    <div onclick="showRegisterForm()" class="login-top-btn-2 col br-custom-2 fs-6 fs-sm-5"
                        id="registerBtn">
                        Đăng kí
                    </div>
                </div>

                <div class="login-body-bg px-0 px-sm-4">
                
                

                    <form class="login-form col-12 col-sm-11" id="loginForm" action="/Mobiphone/login" method="post">
                        <div class="row column-gap-3 align-items-center mx-auto">
                            <div class="col-2 mb-1 mb-sm-0">
                                <label for="loginName" class="form-label m-0">Tên</label>
                            </div>
                            <div class="col-sm col-12">
                                <input type="text" name="user" id="loginName" class="form-control shadow-none"
                                    required>                                  
                            </div>
                        </div>

                        <div class="row mb-4 mx-auto">
                            <div class="form-text fs-8 fw-light">
                                Nhập tên đăng nhập
                            </div>
                        </div>

                        <div class="row column-gap-3 align-items-center mx-auto">
                            <div class="col-2 mb-1 mb-sm-0">
                                <label for="inputPassword1" class="form-label m-0">Mật Khẩu</label>
                            </div>
                            <div class="col-sm col-12 input-group">
                                <input type="password" name="pass" id="inputPassword1" class="form-control shadow-none"
                                    aria-describedby="passwordHelpBlock" required>
                                <button onclick="showPW()" class="btn btn-dark" type="button"><i
                                        class="bi bi-eye-slash-fill" id="showPW_btn"></i></button>
                            </div>
                        </div>

                        <div class="row mb-3 mx-auto">
                            <div id="passwordHelpBlock" class="form-text fs-8 fw-light">
                                Nhập mật khẩu
                            </div>
                        </div>

                        <div class="row mb-4 mx-auto">
                            <div class="form-check ms-2">
                                <input class="form-check-input shadow-none" type="checkbox" id="rememberMe">
                                <label class="form-check-label fw-light fs-8" for="rememberMe">
                                    Lưu
                                </label>
                            </div>
                        </div>

                        <div class="row pt-3 mx-auto">
                            <button class="btn btn-dark col-auto px-3 ms-2 rounded-5" type="submit">Đăng Nhập</button>
                        </div>
                    </form>

                    <form class="register-form col-12 col-sm-11 d-none" id="registerForm" action="/Mobiphone/signup" method="post" >
                        <div class="row column-gap-3 align-items-center mx-auto">
                            <div class="col-2 mb-1 mb-sm-0" style="min-width: max-content;">
                                <label for="signupName" class="form-label m-0">Tên</label>
                            </div>
                            <div class="col-sm col-12">
                                <input type="text" name="user" id="signupName" class="form-control shadow-none"
                                    required>
                            </div>
                        </div>

                        <div class="row mb-4 mx-auto">
                            <div class="form-text fs-8 fw-light">
                                Nhập tên đăng nhập.
                            </div>
                        </div>
       
                        <div class="row column-gap-3 align-items-center mx-auto">
                            <div class="col-2 mb-1 mb-sm-0">
                                <label for="inputEmail" class="form-label m-0">Email</label>
                            </div>
                            <div class="col-sm col-12">
                                <input type="email" name="email" id="inputEmail" class="form-control shadow-none"
                                    aria-describedby="emailHelpBlock" required>
                            </div>
                        </div>

                        <div class="row mb-4 mx-auto">
                            <div id="emailHelpBlock" class="form-text fs-8 fw-light">
                                Nhập địa chỉ email.
                            </div>
                        </div>

                        <div class="row column-gap-3 align-items-center mx-auto">
                            <div class="col-2 mb-1 mb-sm-0">
                                <label for="inputPassword2" class="form-label m-0">Mật Khẩu</label>
                            </div>
                            <div class="col-sm col-12 input-group">
                                <input type="password" name="pass" id="inputPassword2" class="form-control shadow-none"
                                    aria-describedby="passwordHelpBlock" required>
                                <button onclick="showPW2()" class="btn btn-dark" type="button"><i
                                        class="bi bi-eye-slash-fill" id="showPW_btn2"></i></button>
                            </div>
                        </div>

                        <div class="row mb-4 mx-auto">
                            <div id="passwordHelpBlock" class="form-text fs-8 fw-light">
                                Nhập mật khẩu.
                            </div>
                        </div>

                        <div class="row mb-3 mx-auto">
                            <div class="form-check ms-2">
                                <input class="form-check-input shadow-none" type="checkbox" id="rememberMe">
                                <label class="form-check-label fw-light fs-8" for="rememberMe">
                                    I agree to the <a href="#" class="text-decoration-none fw-light">Terms of
                                        Use</a> and <a href="#" class="text-decoration-none fw-light">Privacy
                                        Policy</a>.
                                </label>
                            </div>
                        </div>

                        <div class="row pt-3 mx-auto">
                            <button class="btn btn-dark col-auto px-3 ms-2 rounded-5" type="submit">Đăng Kí</button>
                        </div>
                    </form>

                </div>
            </div>
        </div>

    </main>

    <!-- footer section -->
  <jsp:include page="/frontend/pages/footer.jsp" />

    <!-- Bootstrap JavaScript Libraries -->
    <script src="frontend/assets/js/bootstrap.bundle.js" crossorigin="anonymous"></script>
    <!-- Custom Javascript -->
    <script src="frontend/assets/js/main-script.js"></script>


<script>
        // 1. Hàm chuyển Tab (giữ nguyên logic JS của bạn)
        function showLoginForm() {
            document.getElementById("loginForm").classList.remove("d-none");
            document.getElementById("registerForm").classList.add("d-none");
            
            // Xử lý CSS cho nút (nếu file main-style.css chưa xử lý hover)
            // Cập nhật lại class active cho nút nếu cần
        }

        function showRegisterForm() {
            document.getElementById("loginForm").classList.add("d-none");
            document.getElementById("registerForm").classList.remove("d-none");
        }

        // 2. Hàm hiện password (giữ nguyên)
        function showPW() {
            var x = document.getElementById("inputPassword1");
            var icon = document.getElementById("showPW_btn");
            if (x.type === "password") {
                x.type = "text";
                icon.classList.remove("bi-eye-slash-fill");
                icon.classList.add("bi-eye-fill");
            } else {
                x.type = "password";
                icon.classList.remove("bi-eye-fill");
                icon.classList.add("bi-eye-slash-fill");
            }
        }
        
        function showPW2() {
            var x = document.getElementById("inputPassword2");
            var icon = document.getElementById("showPW_btn2");
            if (x.type === "password") {
                x.type = "text";
                icon.classList.remove("bi-eye-slash-fill");
                icon.classList.add("bi-eye-fill");
            } else {
                x.type = "password";
                icon.classList.remove("bi-eye-fill");
                icon.classList.add("bi-eye-slash-fill");
            }
        }

        // --- PHẦN QUAN TRỌNG: Tự động chuyển tab bằng JSTL ---
        // Khi file JSP được biên dịch, nếu điều kiện đúng, dòng showRegisterForm() sẽ được in ra
        <c:if test="${openRegister == 'true'}">
            showRegisterForm();
        </c:if>

    </script>
    <!-- loader js -->
    <script src="frontend/assets/js/loader.js"></script>

    <!-- scroll smoother -->
    <script src="https://unpkg.com/lenis@1.1.19/dist/lenis.min.js"></script>
    <script src="frontend/assets/js/smoothscroll.js"></script>
</body>

</html>