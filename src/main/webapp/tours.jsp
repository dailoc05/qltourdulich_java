<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<jsp:include page="/includes/header.jsp" />

<script>
function submitFilter() {
    document.getElementById('filterForm').submit();
}
</script>

<section class="py-4 bg-light" style="margin-top: 76px;">
    <div class="container-fluid px-4">

        <div class="row g-4">
            <!-- SIDEBAR BỘ LỌC -->
            <div class="col-lg-3">
                <div class="card border-0 shadow-sm rounded-4" style="position: sticky; top: 90px; max-height: calc(100vh - 110px); overflow-y: auto; scrollbar-width: thin;">
                    <div class="card-body p-3">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h6 class="fw-bold mb-0 text-primary">
                                <i class="fa-solid fa-filter me-2"></i>Bộ lọc
                            </h6>
                            <a href="${pageContext.request.contextPath}/tours" class="text-muted small text-decoration-none">
                                <i class="fa-solid fa-rotate-right me-1"></i>Xóa lọc
                            </a>
                        </div>

                        <form action="${pageContext.request.contextPath}/tours" method="get" id="filterForm">
                            <!-- TÌM KIẾM -->
                            <div class="mb-3">
                                <label class="small fw-bold text-uppercase text-muted mb-2">Tìm kiếm</label>
                                <div class="input-group input-group-sm">
                                    <span class="input-group-text bg-light border-end-0">
                                        <i class="fa-solid fa-magnifying-glass text-muted"></i>
                                    </span>
                                    <input type="text" name="keyword" id="keywordInput"
                                           class="form-control bg-light border-start-0"
                                           placeholder="Tên tour, địa điểm..."
                                           value="${keyword}"
                                           onkeypress="if(event.key==='Enter'){submitFilter();}">
                                </div>
                            </div>

                            <hr class="my-2 opacity-25">

                            <!-- ĐIỂM KHỞI HÀNH -->
                            <div class="mb-3">
                                <label class="small fw-bold text-uppercase text-muted mb-2">Điểm khởi hành</label>
                                <div class="form-check py-1">
                                    <input class="form-check-input" type="radio" name="diemKhoiHanh"
                                           id="depAll" value="Tất cả"
                                           onchange="submitFilter()"
                                           ${empty diemKhoiHanh or diemKhoiHanh == 'Tất cả' ? 'checked' : ''}>
                                    <label class="form-check-label small" for="depAll">Tất cả</label>
                                </div>
                                <div class="form-check py-1">
                                    <input class="form-check-input" type="radio" name="diemKhoiHanh"
                                           id="depHN" value="Hà Nội"
                                           onchange="submitFilter()"
                                           ${diemKhoiHanh == 'Hà Nội' ? 'checked' : ''}>
                                    <label class="form-check-label small" for="depHN">Hà Nội</label>
                                </div>
                                <div class="form-check py-1">
                                    <input class="form-check-input" type="radio" name="diemKhoiHanh"
                                           id="depHCM" value="Hồ Chí Minh"
                                           onchange="submitFilter()"
                                           ${diemKhoiHanh == 'Hồ Chí Minh' ? 'checked' : ''}>
                                    <label class="form-check-label small" for="depHCM">Hồ Chí Minh</label>
                                </div>
                            </div>

                            <hr class="my-2 opacity-25">

                            <!-- THỜI GIAN TOUR -->
                            <div class="mb-3">
                                <label class="small fw-bold text-uppercase text-muted mb-2">Thời gian tour</label>
                                <div class="form-check py-1">
                                    <input class="form-check-input" type="radio" name="thoiGian"
                                           id="durAll" value=""
                                           onchange="submitFilter()"
                                           ${empty thoiGian ? 'checked' : ''}>
                                    <label class="form-check-label small" for="durAll">Tất cả</label>
                                </div>
                                <div class="form-check py-1">
                                    <input class="form-check-input" type="radio" name="thoiGian"
                                           id="durUnder3" value="duoi3"
                                           onchange="submitFilter()"
                                           ${thoiGian == 'duoi3' ? 'checked' : ''}>
                                    <label class="form-check-label small" for="durUnder3">Dưới 3 ngày</label>
                                </div>
                                <div class="form-check py-1">
                                    <input class="form-check-input" type="radio" name="thoiGian"
                                           id="dur3n2d" value="3n2d"
                                           onchange="submitFilter()"
                                           ${thoiGian == '3n2d' ? 'checked' : ''}>
                                    <label class="form-check-label small" for="dur3n2d">3 ngày 2 đêm</label>
                                </div>
                                <div class="form-check py-1">
                                    <input class="form-check-input" type="radio" name="thoiGian"
                                           id="dur4n3d" value="4n3d"
                                           onchange="submitFilter()"
                                           ${thoiGian == '4n3d' ? 'checked' : ''}>
                                    <label class="form-check-label small" for="dur4n3d">4 ngày 3 đêm</label>
                                </div>
                                <div class="form-check py-1">
                                    <input class="form-check-input" type="radio" name="thoiGian"
                                           id="dur5n4d" value="5n4d"
                                           onchange="submitFilter()"
                                           ${thoiGian == '5n4d' ? 'checked' : ''}>
                                    <label class="form-check-label small" for="dur5n4d">5 ngày 4 đêm</label>
                                </div>
                                <div class="form-check py-1">
                                    <input class="form-check-input" type="radio" name="thoiGian"
                                           id="dur6n5d" value="6n5d"
                                           onchange="submitFilter()"
                                           ${thoiGian == '6n5d' ? 'checked' : ''}>
                                    <label class="form-check-label small" for="dur6n5d">6 ngày 5 đêm</label>
                                </div>
                                <div class="form-check py-1">
                                    <input class="form-check-input" type="radio" name="thoiGian"
                                           id="dur7n6d" value="7n6d"
                                           onchange="submitFilter()"
                                           ${thoiGian == '7n6d' ? 'checked' : ''}>
                                    <label class="form-check-label small" for="dur7n6d">7 ngày 6 đêm</label>
                                </div>
                                <div class="form-check py-1">
                                    <input class="form-check-input" type="radio" name="thoiGian"
                                           id="durOver7" value="hon7"
                                           onchange="submitFilter()"
                                           ${thoiGian == 'hon7' ? 'checked' : ''}>
                                    <label class="form-check-label small" for="durOver7">Hơn 7 ngày</label>
                                </div>
                            </div>

                            <button type="submit" class="btn btn-primary btn-sm w-100 rounded-pill">
                                <i class="fa-solid fa-magnifying-glass me-1"></i>Tìm kiếm
                            </button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- DANH SÁCH TOUR -->
            <div class="col-lg-9">
                <div class="d-flex justify-content-between align-items-center mb-3 pb-2 border-bottom">
                    <p class="mb-0 text-muted">
                        Tìm thấy <strong class="text-dark fs-6">${fn:length(tours)}</strong> tour phù hợp
                        <c:if test="${not empty keyword}">
                            với từ khóa "<strong>${keyword}</strong>"
                        </c:if>
                    </p>
                </div>

                <div class="row g-3">
                    <c:choose>
                        <c:when test="${empty tours}">
                            <div class="col-12 text-center py-5">
                                <i class="fa-solid fa-map-location-dot fa-3x text-muted mb-3"></i>
                                <h5 class="text-muted">Không tìm thấy tour nào phù hợp.</h5>
                                <a href="${pageContext.request.contextPath}/tours" class="btn btn-outline-primary mt-2">Xem tất cả tour</a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="tour" items="${tours}" varStatus="loop">
                                <div class="col-sm-6 col-xl-4">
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
                                                <img src="${imgUrl}" alt="${tour.tenTour}" class="card-img-top tour-img" style="height: 220px; object-fit:cover;">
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
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</section>

<jsp:include page="/includes/footer.jsp" />
