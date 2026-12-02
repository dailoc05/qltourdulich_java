<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="isHome" value="true" scope="request" />
<jsp:include page="/includes/header.jsp" />

<!-- Hero Section - Slideshow -->
<section class="hero-section" style="cursor: pointer;">
    <c:set var="totalSlides" value="${not empty heroTours ? fn:length(heroTours) : 4}" />
    <c:set var="animDuration" value="${totalSlides * 7}" />
    <%
        double duration = ((Number)pageContext.getAttribute("animDuration")).doubleValue();
        String p1 = String.format(java.util.Locale.US, "%.1f", 140.0 / duration);
        String p2 = String.format(java.util.Locale.US, "%.1f", 616.0 / duration);
        String p3 = String.format(java.util.Locale.US, "%.1f", 756.0 / duration);
        pageContext.setAttribute("p1", p1);
        pageContext.setAttribute("p2", p2);
        pageContext.setAttribute("p3", p3);
    %>
    <c:set var="dynamicCss">
        @keyframes dynamicHeroSlide {
            0%   { opacity: 0; transform: scale(1.08); }
            ${p1}% { opacity: 1; transform: scale(1.04); }
            ${p2}% { opacity: 1; transform: scale(1); }
            ${p3}% { opacity: 0; transform: scale(0.98); }
            100% { opacity: 0; transform: scale(0.98); }
        }
        .hero-slide {
            animation-name: dynamicHeroSlide !important;
            animation-duration: ${animDuration}s !important;
            animation-timing-function: linear !important;
            animation-iteration-count: infinite !important;
        }
    </c:set>
    <style>
        ${dynamicCss}
    </style>

    <!-- Background Slides (clickable) -->
    <c:choose>
        <c:when test="${not empty heroTours}">
            <c:forEach var="tour" items="${heroTours}" varStatus="status">
                <c:set var="heroImgUrl" value="${tour.hinhAnh}" />
                <c:if test="${not empty heroImgUrl and !fn:startsWith(heroImgUrl, 'http') and !fn:startsWith(heroImgUrl, '/')}">
                    <c:set var="heroImgUrl" value="${pageContext.request.contextPath}/assets/images/${heroImgUrl}" />
                </c:if>
                <a href="${pageContext.request.contextPath}/tours?keyword=${tour.diemDen}" class="hero-slide" style="background-image: url('${heroImgUrl}'); text-decoration:none; display:block; animation-delay: ${status.index * 7}s;"></a>
            </c:forEach>
        </c:when>
        <c:otherwise>
            <a href="${pageContext.request.contextPath}/tours?keyword=biển" class="hero-slide" style="background-image: url('https://images.unsplash.com/photo-1506929562872-bb421503ef21?w=2000&q=80'); text-decoration:none; display:block;"></a>
            <a href="${pageContext.request.contextPath}/tours?keyword=Hội+An" class="hero-slide" style="background-image: url('https://images.unsplash.com/photo-1528360983277-13d401cdc186?w=2000&q=80'); text-decoration:none; display:block; animation-delay: 7s;"></a>
            <a href="${pageContext.request.contextPath}/tours?keyword=Sapa" class="hero-slide" style="background-image: url('https://images.unsplash.com/photo-1540611025311-01df3cef54b5?w=2000&q=80'); text-decoration:none; display:block; animation-delay: 14s;"></a>
            <a href="${pageContext.request.contextPath}/tours?keyword=Phú+Quốc" class="hero-slide" style="background-image: url('https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=2000&q=80'); text-decoration:none; display:block; animation-delay: 21s;"></a>
        </c:otherwise>
    </c:choose>

    <!-- Overlay gradient (lighter) -->
    <div class="hero-overlay" style="background: linear-gradient(to top, rgba(5,10,25,0.75) 0%, rgba(5,10,25,0.2) 60%, rgba(5,10,25,0.05) 100%);"></div>

    <!-- Button bottom-left + caption -->
    <div style="position:absolute; bottom:48px; left:48px; z-index:3;">
        <!-- Location caption -->
        <div style="display:flex; align-items:center; gap:6px; margin-bottom:14px; color:rgba(255,255,255,0.9); font-size:0.85rem; font-weight:500; letter-spacing:0.8px;">
            <i class="fa-solid fa-location-dot" style="color:#818cf8;"></i>
            <span id="heroCaptionText">
                <c:choose>
                    <c:when test="${not empty heroTours}">${heroTours[0].diemDen}</c:when>
                    <c:otherwise>Bãi biển nhiệt đới</c:otherwise>
                </c:choose>
            </span>
        </div>
        <!-- Button -->
        <a href="#tours" class="btn btn-primary-custom btn-lg px-5 rounded-pill" data-aos="fade-up" data-aos-delay="200">
            <i class="fa-solid fa-compass me-2"></i>Khám Phá Ngay
        </a>
    </div>

    <!-- Slide indicators bottom-right -->
    <div style="position:absolute; bottom:56px; right:48px; z-index:3; display:flex; gap:8px; align-items:center;">
        <c:choose>
            <c:when test="${not empty heroTours}">
                <c:forEach var="tour" items="${heroTours}" varStatus="status">
                    <div class="hero-dot ${status.first ? 'active' : ''}"></div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="hero-dot active"></div>
                <div class="hero-dot"></div>
                <div class="hero-dot"></div>
                <div class="hero-dot"></div>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<script>
(function() {
    const dots = document.querySelectorAll('.hero-dot');
    const captionEl = document.getElementById('heroCaptionText');
    
    let captions = [];
    <c:choose>
        <c:when test="${not empty heroTours}">
            <c:forEach var="tour" items="${heroTours}">
                captions.push('${fn:escapeXml(tour.diemDen)}');
            </c:forEach>
        </c:when>
        <c:otherwise>
            captions = ['Bãi biển nhiệt đới', 'Phố cổ Hội An', 'Ruộng bậc thang Sapa', 'Đảo Phú Quốc'];
        </c:otherwise>
    </c:choose>

    if(dots.length > 0) {
        let current = 0;
        setInterval(function() {
            dots[current].classList.remove('active');
            current = (current + 1) % dots.length;
            dots[current].classList.add('active');
            if (captionEl && captions.length > 0) {
                captionEl.style.opacity = '0';
                setTimeout(function() {
                    captionEl.textContent = captions[current];
                    captionEl.style.opacity = '1';
                }, 350);
            }
        }, 7000);
    }
})();
</script>




<!-- Tours Section -->
<!-- Main Content Wrapper -->
<div style="background-color: #f8fafc; position: relative;">

    <!-- Search Form (Glassmorphism) -->
    <div class="container" style="padding-top: 30px; padding-bottom: 20px; position: relative; z-index: 5;">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="p-3 rounded-4 shadow-lg" style="background: rgba(255, 255, 255, 0.9); backdrop-filter: blur(16px); -webkit-backdrop-filter: blur(16px); border: 1px solid rgba(255, 255, 255, 0.4);">
                    <form action="${pageContext.request.contextPath}/tours" method="get" id="searchForm" class="m-0">
                        <div class="row g-2 align-items-center">
                            <div class="col-md-9 position-relative">
                                <div class="d-flex align-items-center bg-white rounded-pill px-3 py-1 border shadow-sm transition-all search-input-wrapper">
                                    <i class="fa-solid fa-location-dot text-primary me-2"></i>
                                    <input type="text" name="keyword" class="form-control border-0 shadow-none bg-transparent py-2 px-0" placeholder="Bạn muốn khám phá nơi nào?">
                                </div>
                            </div>
                            <div class="col-md-3">
                                <button type="submit" class="btn btn-primary w-100 rounded-pill shadow-sm fw-bold d-flex align-items-center justify-content-center gap-2 py-2 btn-search-hover" style="height: 100%;">
                                    <i class="fa-solid fa-magnifying-glass"></i> Tìm Kiếm
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Why Choose Us Section -->
    <section class="py-5 mt-4">
        <div class="container py-4">
            <div class="row g-4 text-center justify-content-center">
                <div class="col-md-4 col-lg-3" data-aos="fade-up" data-aos-delay="100">
                    <div class="feature-box p-4 rounded-4 bg-white shadow-sm h-100 border-0 transition-all">
                        <div class="icon-wrapper mx-auto mb-4 d-flex align-items-center justify-content-center rounded-circle" style="width: 70px; height: 70px; background: linear-gradient(135deg, #e0e7ff, #ede9fe); color: #4f46e5;">
                            <i class="fa-solid fa-wallet fs-2"></i>
                        </div>
                        <h5 class="fw-bold mb-3">Giá Trị Tốt Nhất</h5>
                        <p class="text-muted small mb-0">Cam kết mang lại mức giá hợp lý với trải nghiệm vượt ngoài mong đợi cho mọi hành trình.</p>
                    </div>
                </div>
                <div class="col-md-4 col-lg-3" data-aos="fade-up" data-aos-delay="200">
                    <div class="feature-box p-4 rounded-4 bg-white shadow-sm h-100 border-0 transition-all">
                        <div class="icon-wrapper mx-auto mb-4 d-flex align-items-center justify-content-center rounded-circle" style="width: 70px; height: 70px; background: linear-gradient(135deg, #fce7f3, #fae8ff); color: #db2777;">
                            <i class="fa-solid fa-headset fs-2"></i>
                        </div>
                        <h5 class="fw-bold mb-3">Hỗ Trợ 24/7</h5>
                        <p class="text-muted small mb-0">Đội ngũ chuyên nghiệp luôn sẵn sàng hỗ trợ bạn bất cứ lúc nào, ở bất cứ nơi đâu.</p>
                    </div>
                </div>
                <div class="col-md-4 col-lg-3" data-aos="fade-up" data-aos-delay="300">
                    <div class="feature-box p-4 rounded-4 bg-white shadow-sm h-100 border-0 transition-all">
                        <div class="icon-wrapper mx-auto mb-4 d-flex align-items-center justify-content-center rounded-circle" style="width: 70px; height: 70px; background: linear-gradient(135deg, #dcfce7, #ccfbf1); color: #059669;">
                            <i class="fa-solid fa-map-location-dot fs-2"></i>
                        </div>
                        <h5 class="fw-bold mb-3">Lịch Trình Đa Dạng</h5>
                        <p class="text-muted small mb-0">Hàng trăm điểm đến hấp dẫn được cập nhật liên tục, đáp ứng mọi nhu cầu khám phá.</p>
                    </div>
                </div>
                <div class="col-md-4 col-lg-3" data-aos="fade-up" data-aos-delay="400">
                    <div class="feature-box p-4 rounded-4 bg-white shadow-sm h-100 border-0 transition-all">
                        <div class="icon-wrapper mx-auto mb-4 d-flex align-items-center justify-content-center rounded-circle" style="width: 70px; height: 70px; background: linear-gradient(135deg, #fef3c7, #fef08a); color: #d97706;">
                            <i class="fa-solid fa-shield-halved fs-2"></i>
                        </div>
                        <h5 class="fw-bold mb-3">An Toàn Tuyệt Đối</h5>
                        <p class="text-muted small mb-0">Đối tác uy tín, bảo hiểm du lịch toàn diện giúp bạn hoàn toàn an tâm tận hưởng.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Popular Destinations Section (Bento Grid) -->
    <section class="py-5">
        <div class="container">
            <div class="d-flex justify-content-between align-items-end mb-4" data-aos="fade-up">
                <div>
                    <h2 class="fw-bold text-dark mb-2">Điểm Đến <span style="color: #4f46e5;">Yêu Thích</span></h2>
                    <p class="text-muted mb-0">Khám phá những vùng đất đẹp nhất qua góc nhìn của chúng tôi</p>
                </div>
                <a href="${pageContext.request.contextPath}/tours" class="btn btn-outline-primary rounded-pill px-4 d-none d-md-inline-block">Xem tất cả <i class="fa-solid fa-arrow-right ms-1"></i></a>
            </div>

            <div class="row g-3">
                <c:forEach var="dest" items="${topDestinations}" varStatus="status">
                    <c:set var="destClass" value="" />
                    <c:set var="destHeight" value="" />
                    <c:choose>
                        <c:when test="${status.index == 0}">
                            <c:set var="destClass" value="col-md-6 col-lg-8" />
                            <c:set var="destHeight" value="400px" />
                        </c:when>
                        <c:when test="${status.index == 1}">
                            <c:set var="destClass" value="col-md-6 col-lg-4" />
                            <c:set var="destHeight" value="400px" />
                        </c:when>
                        <c:otherwise>
                            <c:set var="destClass" value="col-md-4" />
                            <c:set var="destHeight" value="250px" />
                        </c:otherwise>
                    </c:choose>

                    <div class="${destClass}" data-aos="fade-up" data-aos-delay="${(status.index + 1) * 100}">
                        <a href="${pageContext.request.contextPath}/tours?keyword=${dest.diemDen}" class="destination-card text-decoration-none d-block overflow-hidden rounded-4 position-relative" style="height: ${destHeight};">
                            <c:set var="imgUrl" value="${dest.hinhAnh}" />
                            <c:if test="${not empty imgUrl and !fn:startsWith(imgUrl, 'http') and !fn:startsWith(imgUrl, '/')}">
                                <c:set var="imgUrl" value="${pageContext.request.contextPath}/assets/images/${imgUrl}" />
                            </c:if>
                            <c:if test="${empty imgUrl}">
                                <c:set var="imgUrl" value="https://images.unsplash.com/photo-1506929562872-bb421503ef21?q=80&w=800&auto=format&fit=crop" />
                            </c:if>
                            <img src="${imgUrl}" class="w-100 h-100 object-fit-cover dest-img" alt="${dest.diemDen}">
                            <div class="dest-overlay position-absolute bottom-0 start-0 w-100 p-4" style="background: linear-gradient(to top, rgba(0,0,0,0.8), transparent);">
                                <h3 class="text-white fw-bold mb-1">${dest.diemDen}</h3>
                                <c:if test="${status.index < 2}">
                                    <span class="text-white-50"><i class="fa-solid fa-map-pin me-1"></i>Việt Nam</span>
                                </c:if>
                            </div>
                        </a>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <!-- Featured Tours Section -->
    <section id="tours" class="py-5">
        <div class="container">

        <div class="text-center mb-5" data-aos="fade-up" data-aos-duration="800">
            <!-- Section badge -->
            <span style="display:inline-block; background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%); color:#fff; font-size:0.78rem; font-weight:700; letter-spacing:2px; text-transform:uppercase; padding:6px 18px; border-radius:50px; margin-bottom:16px;">
                <i class="fa-solid fa-star me-1"></i> Được Yêu Thích Nhất
            </span>

            <h2 class="fw-bold mb-2" style="font-size: clamp(1.8rem, 4vw, 2.5rem); color: #0f172a; line-height: 1.2;" data-aos="fade-up" data-aos-delay="100">
                Tour <span style="background: linear-gradient(135deg, #6366f1, #0ea5e9); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;">Nổi Bật</span>
            </h2>

            <p class="text-muted mb-3" style="font-size:1.05rem; max-width:500px; margin:0 auto;" data-aos="fade-up" data-aos-delay="150">
                Những hành trình tuyệt vời được chúng tôi tinh chọn dành riêng cho bạn
            </p>

            <!-- Decorative underline -->
            <div data-aos="zoom-in" data-aos-delay="200" style="display:flex; align-items:center; justify-content:center; gap:8px; margin-top:12px;">
                <div style="width:40px; height:3px; border-radius:99px; background: linear-gradient(90deg, transparent, #6366f1);"></div>
                <div style="width:12px; height:12px; border-radius:50%; background: #6366f1;"></div>
                <div style="width:60px; height:3px; border-radius:99px; background: linear-gradient(90deg, #6366f1, #0ea5e9);"></div>
                <div style="width:12px; height:12px; border-radius:50%; background: #0ea5e9;"></div>
                <div style="width:40px; height:3px; border-radius:99px; background: linear-gradient(90deg, #0ea5e9, transparent);"></div>
            </div>
        </div>
        
        <div class="row g-4 mb-5">
            <c:forEach var="tour" items="${tours}" varStatus="loop">
                <div class="col-md-6 col-lg-4" data-aos="fade-up" data-aos-delay="${loop.index * 100}">
                    <div class="card tour-card h-100 border-0 shadow-sm rounded-4 text-decoration-none text-dark transition-all">
                        <div class="position-relative">
                            <c:set var="imgUrl" value="${tour.hinhAnh}" />
                            <c:if test="${empty imgUrl}">
                                <c:set var="imgUrl" value="https://images.unsplash.com/photo-1504280502226-f4c9c9a59593?w=800&q=80" />
                            </c:if>
                            <c:if test="${!fn:startsWith(imgUrl, 'http') and !fn:startsWith(imgUrl, '/')}">
                                <c:set var="imgUrl" value="${pageContext.request.contextPath}/assets/images/${imgUrl}" />
                            </c:if>
                            <a href="${pageContext.request.contextPath}/tour-detail?id=${tour.id}" class="d-block overflow-hidden rounded-top-4 position-relative">
                                <img src="${imgUrl}" class="card-img-top tour-img" alt="${tour.tenTour}" style="height: 240px; object-fit: cover;">
                                <c:if test="${tour.soChoConLai <= 0 || tour.trangThai != 'MO_BAN'}">
                                    <div class="position-absolute top-0 start-0 w-100 h-100 d-flex align-items-center justify-content-center" style="background: rgba(0,0,0,0.5); z-index: 2;">
                                        <span class="text-white fw-bold bg-danger px-3 py-1 rounded-pill" style="letter-spacing: 1px;">HẾT CHỖ</span>
                                    </div>
                                </c:if>
                            </a>
                            <div class="position-absolute top-0 end-0 m-3 px-3 py-1 rounded-pill fw-bold text-dark" style="font-size: 0.9rem; background: rgba(255, 255, 255, 0.85); backdrop-filter: blur(4px); box-shadow: 0 2px 8px rgba(0,0,0,0.1); z-index: 3;">
                                ${tour.soNgay} Ngày
                            </div>
                        </div>
                        <div class="card-body d-flex flex-column p-4">
                            <a href="${pageContext.request.contextPath}/tour-detail?id=${tour.id}" class="text-decoration-none text-dark">
                                <h5 class="fw-bold mb-2 text-dark tour-title" style="font-size: 1.25rem;">${tour.tenTour}</h5>
                            </a>
                            
                            <div class="d-flex align-items-center mb-3 small">
                                <div class="text-warning me-2">
                                    <c:forEach begin="1" end="5" var="s">
                                        <i class="fa-${s <= (avgRatings[tour.id] != null ? avgRatings[tour.id] : 5) ? 'solid' : 'regular'} fa-star"></i>
                                    </c:forEach>
                                </div>
                                <span class="fw-bold me-1 text-dark">${avgRatings[tour.id] != null ? String.format('%.1f', avgRatings[tour.id]) : '5,0'}</span>
                                <span class="text-muted">(${reviewCounts[tour.id] != null ? reviewCounts[tour.id] : '0'} đánh giá)</span>
                            </div>
                            
                            <div class="d-flex align-items-center mb-2 text-muted" style="font-size: 0.9rem;">
                                <div class="d-flex align-items-center me-3">
                                    <i class="fa-solid fa-location-dot text-primary opacity-75 me-1"></i>
                                    <span>${tour.diemDen}</span>
                                </div>
                                <div class="d-flex align-items-center">
                                    <i class="fa-regular fa-clock text-primary opacity-75 me-1"></i>
                                    <span>${tour.soNgay}N<c:if test="${tour.soNgay > 1}">${tour.soNgay - 1}Đ</c:if></span>
                                </div>
                            </div>
                            
                            <!-- Danh sách ngày khởi hành -->
                                <div class="d-flex gap-2 overflow-auto schedule-list" style="margin-bottom: 0.5rem;">
                                    <style>
                                        .schedule-list::-webkit-scrollbar { height: 4px; }
                                        .schedule-list::-webkit-scrollbar-track { background: transparent; }
                                        .schedule-list::-webkit-scrollbar-thumb { background: rgba(0,0,0,0.15); border-radius: 10px; }
                                    </style>
                                <c:choose>
                                    <c:when test="${not empty tour.lichKhoiHanhs}">
                                        <c:forEach var="sch" items="${tour.lichKhoiHanhs}">
                                            <a href="${pageContext.request.contextPath}/tour-detail?id=${tour.id}&date=${sch.ngayKhoiHanh}" class="text-decoration-none">
                                                <div class="border flex-shrink-0 text-center bg-white fw-medium date-box hover-shadow transition-all" style="border-color: #ef4444 !important; color: #ef4444; font-size: 0.8rem; min-width: 48px; border-radius: 6px; padding: 2px 6px;">
                                                    <fmt:formatDate value="${sch.ngayKhoiHanh}" pattern="dd/MM"/>
                                                </div>
                                            </a>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="${pageContext.request.contextPath}/tour-detail?id=${tour.id}&date=${tour.ngayKhoiHanh}" class="text-decoration-none">
                                            <div class="border flex-shrink-0 text-center bg-white fw-medium date-box hover-shadow transition-all" style="border-color: #ef4444 !important; color: #ef4444; font-size: 0.8rem; min-width: 48px; border-radius: 6px; padding: 2px 6px;">
                                                <fmt:formatDate value="${tour.ngayKhoiHanh}" pattern="dd/MM"/>
                                            </div>
                                        </a>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            
                            <hr class="mt-auto mb-3 opacity-25">
                            
                            <div class="d-flex justify-content-between align-items-end">
                                <div>
                                    <div class="text-muted small mb-1">Giá từ</div>
                                    <c:choose>
                                        <c:when test="${not empty tour.giaGiam and tour.giaGiam > 0}">
                                            <del class="text-muted d-block" style="font-size: 0.9rem;"><fmt:formatNumber value="${tour.giaTour}" type="currency" currencySymbol="₫" maxFractionDigits="0" /></del>
                                            <span class="fw-bold text-danger" style="font-size: 1.6rem;"><fmt:formatNumber value="${tour.giaGiam}" type="currency" currencySymbol="₫" maxFractionDigits="0" /></span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="fw-bold text-danger" style="font-size: 1.6rem;"><fmt:formatNumber value="${tour.giaTour}" type="currency" currencySymbol="₫" maxFractionDigits="0" /></span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <a href="${pageContext.request.contextPath}/tour-detail?id=${tour.id}" class="fw-bold text-dark text-decoration-none">Chi tiết</a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
        
        <div class="text-center" data-aos="fade-up">
            <a href="${pageContext.request.contextPath}/tours" class="btn btn-outline-primary btn-lg rounded-pill px-5">Xem tất cả Tour <i class="fa-solid fa-arrow-right ms-2"></i></a>
        </div>
    </div>
</section>
</div>

<jsp:include page="/includes/footer.jsp" />
