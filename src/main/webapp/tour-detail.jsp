<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<jsp:include page="/includes/header.jsp" />

<style>
/* Gallery CSS */
.tour-gallery-wrapper {
    display: flex;
    flex-direction: column;
    gap: 10px;
}
.tg-main-slider {
    position: relative;
    width: 100%;
    border-radius: 20px;
    overflow: hidden;
    background: transparent;
    aspect-ratio: 16 / 9;
}
.tg-slide {
    position: absolute;
    top: 0; left: 0;
    width: 100%; height: 100%;
    opacity: 0;
    transition: opacity 0.3s ease;
    z-index: 1;
    display: flex;
    align-items: center;
    justify-content: center;
}
.tg-slide.active {
    opacity: 1;
    z-index: 2;
}
.tg-img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    cursor: zoom-in;
}
.tg-iframe, .tg-video {
    width: 100%;
    height: 100%;
    border: none;
}
.tg-nav {
    position: absolute;
    top: 50%;
    transform: translateY(-50%);
    background: rgba(255,255,255,0.7);
    color: #333;
    border: none;
    width: 40px; height: 40px;
    border-radius: 50%;
    z-index: 3;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: 0.3s;
    opacity: 0;
    visibility: hidden;
}
.tg-main-slider:hover .tg-nav {
    opacity: 1;
    visibility: visible;
}
.tg-nav:hover { background: white; box-shadow: 0 4px 12px rgba(0,0,0,0.15); }
.tg-prev { left: 15px; }
.tg-next { right: 15px; }
.tg-expand-btn {
    position: absolute;
    bottom: 20px; right: 20px;
    background: white;
    color: #333;
    border: none;
    width: 40px; height: 40px;
    border-radius: 50%;
    cursor: pointer;
    z-index: 3;
    display: flex; align-items: center; justify-content: center;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    transition: 0.2s;
}
.tg-expand-btn:hover {
    background: #f8f9fa;
    transform: scale(1.05);
}
.tg-counter { display: none; } /* Hide counter in new design */
.tg-thumbs-wrap {
    width: 100%;
    overflow-x: auto;
    scrollbar-width: none;
}
.tg-thumbs-wrap::-webkit-scrollbar { height: 6px; }
.tg-thumbs-wrap::-webkit-scrollbar-track { background: transparent; }
.tg-thumbs-wrap::-webkit-scrollbar-thumb { background: rgba(0,0,0,0.2); border-radius: 10px; }
.tg-thumbs {
    display: flex;
    gap: 12px;
    justify-content: center;
    margin-top: 5px;
}
.tg-thumb {
    width: 60px;
    height: 60px;
    border-radius: 12px;
    overflow: hidden;
    cursor: pointer;
    position: relative;
    border: 2px solid transparent;
    transition: 0.2s;
    flex-shrink: 0;
    background: transparent;
}
.tg-thumb.active { border-color: var(--primary); }
.tg-thumb img {
    width: 100%; height: 100%;
    object-fit: cover;
    opacity: 0.5;
    transition: 0.3s;
}
.tg-thumb:hover img { opacity: 0.8; }
.tg-thumb.active img { opacity: 1; }
.tg-thumb-play {
    position: absolute;
    top: 50%; left: 50%;
    transform: translate(-50%, -50%);
    color: white;
    font-size: 1rem;
    text-shadow: 0 2px 4px rgba(0,0,0,0.5);
}
/* Lightbox */
.tg-lightbox {
    position: fixed;
    top: 0; left: 0; width: 100%; height: 100%;
    background: rgba(0,0,0,0.9);
    z-index: 9999;
    display: none;
    align-items: center;
    justify-content: center;
}
.tg-lightbox.active { display: flex; }
.tg-lb-content {
    width: 90%; height: 90%;
    display: flex; align-items: center; justify-content: center;
}
.tg-lb-content img {
    max-width: 100%; max-height: 100%;
    object-fit: contain;
}
.tg-lb-close {
    position: absolute; top: 20px; right: 20px;
    background: none; border: none; color: white;
    font-size: 2rem; cursor: pointer; z-index: 10000;
}
.tg-lb-nav {
    position: absolute; top: 50%; transform: translateY(-50%);
    background: rgba(255,255,255,0.1); border: none;
    color: white; font-size: 2rem; padding: 15px 20px;
    cursor: pointer; z-index: 10000; transition: 0.2s;
}
.tg-lb-nav:hover { background: rgba(255,255,255,0.2); }
.tg-lb-prev { left: 20px; }
.tg-lb-next { right: 20px; }
.tg-lb-counter {
    position: absolute; bottom: 20px; left: 50%;
    transform: translateX(-50%); color: white;
    font-size: 1.1rem;
}
</style>

<section class="mt-4 pt-4">
    <div class="container">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/tours">Tour</a></li>
                <li class="breadcrumb-item active" aria-current="page">${tour.tenTour}</li>
            </ol>
        </nav>        <!-- TITLE -->
        <div class="card border-0 rounded-4 shadow-sm p-4 mb-4">
            <h2 class="fw-bold mb-2">${tour.tenTour}</h2>
            <div class="d-flex flex-wrap gap-2 mb-2">
                <span class="badge bg-light text-dark border py-2 px-3"><i class="fa-solid fa-tag text-danger me-1"></i> ${tour.diemDen}</span>
                <span class="badge bg-light text-dark border py-2 px-3">${tour.soNgay} ngày</span>
                <c:if test="${not empty tour.loaiTour}">
                    <span class="badge bg-light text-dark border py-2 px-3">${tour.loaiTour}</span>
                </c:if>
            </div>
            <!-- Sao đánh giá -->
            <div class="d-flex align-items-center gap-2">
                <c:choose>
                    <c:when test="${reviewCount > 0}">
                        <c:forEach begin="1" end="5" var="s">
                            <i class="fa-${s <= avgRating ? 'solid' : (s - avgRating < 1 ? 'regular' : 'regular')} fa-star" style="color: #f59e0b;"></i>
                        </c:forEach>
                        <span class="fw-bold">${String.format('%.1f', avgRating)}</span>
                        <span class="text-muted small">(${reviewCount} đánh giá)</span>
                    </c:when>
                    <c:otherwise>
                        <c:forEach begin="1" end="5">
                            <i class="fa-regular fa-star text-muted"></i>
                        </c:forEach>
                        <span class="text-muted small">Chưa có đánh giá</span>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <div class="row mb-5">
            <!-- TRÁI: Gallery & Lịch trình khởi hành -->
            <div class="col-lg-8 mb-4">
                
                <!-- Gallery Hình Ảnh -->
                <div class="mb-5">
                    <c:choose>
                        <c:when test="${not empty tour.thuVienMedia}">
                            <c:set var="mediaArray" value="${fn:split(tour.thuVienMedia, ',')}" />
                            <c:set var="totalMedia" value="${fn:length(mediaArray)}" />
                        </c:when>
                        <c:otherwise>
                            <%-- Tạo array 1 phần tử từ hinh_anh --%>
                            <c:set var="fallbackImg" value="${tour.hinhAnh}" />
                            <c:if test="${empty fallbackImg}">
                                <c:set var="fallbackImg" value="https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=1200&q=80" />
                            </c:if>
                            <c:if test="${not fn:startsWith(fallbackImg, 'http') and not fn:startsWith(fallbackImg, '/')}">
                                <c:set var="fallbackImg" value="${pageContext.request.contextPath}/assets/images/${fallbackImg}" />
                            </c:if>
                            <c:set var="mediaArray" value="${fn:split(fallbackImg, '@@@@')}" />
                            <c:set var="totalMedia" value="1" />
                        </c:otherwise>
                    </c:choose>

                    <div class="tour-gallery-wrapper">
                        <%-- ── CAROUSEL CHÍNH ── --%>
                        <div class="tg-main-slider" id="tgMainSlider">
                            <c:forEach var="mediaUrl" items="${mediaArray}" varStatus="loop">
                                <c:set var="url" value="${fn:trim(mediaUrl)}" />
                                <c:if test="${not fn:startsWith(url, 'http') and not fn:startsWith(url, '/') and not fn:contains(url, 'youtube') and not fn:contains(url, 'youtu.be')}">
                                    <c:set var="url" value="${pageContext.request.contextPath}/assets/images/${url}" />
                                </c:if>

                                <div class="tg-slide ${loop.first ? 'active' : ''}" data-index="${loop.index}" data-url="${url}"
                                     data-type="${fn:contains(url,'youtube.com') or fn:contains(url,'youtu.be') ? 'youtube' : (fn:endsWith(fn:toLowerCase(url),'.mp4') or fn:endsWith(fn:toLowerCase(url),'.webm') ? 'video' : 'image')}">

                                    <c:choose>
                                        <c:when test="${fn:contains(url,'youtube.com') or fn:contains(url,'youtu.be')}">
                                            <c:set var="vid" value="${fn:substringAfter(url,'v=')}" />
                                            <c:if test="${fn:contains(url,'youtu.be')}"><c:set var="vid" value="${fn:substringAfter(url,'youtu.be/')}" /></c:if>
                                            <c:set var="vid" value="${fn:substring(vid,0,11)}" />
                                            <iframe class="tg-iframe" src="https://www.youtube.com/embed/${vid}?rel=0" allowfullscreen title="YouTube"></iframe>
                                        </c:when>
                                        <c:when test="${fn:endsWith(fn:toLowerCase(url),'.mp4') or fn:endsWith(fn:toLowerCase(url),'.webm')}">
                                            <video class="tg-video" controls preload="metadata">
                                                <source src="${url}" />
                                            </video>
                                        </c:when>
                                        <c:otherwise>
                                            <img src="${url}" alt="${tour.tenTour}" class="tg-img"
                                                 onclick="openLightbox(${loop.index})"
                                                 onerror="this.src='https://placehold.co/1200x675?text=No+Image'">
                                            <button class="tg-expand-btn" onclick="openLightbox(${loop.index})" title="Xem toàn màn hình">
                                                <i class="fa-solid fa-expand"></i>
                                            </button>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </c:forEach>

                            <c:if test="${totalMedia > 1}">
                                <button class="tg-nav tg-prev" onclick="slideGallery(-1)" aria-label="Ảnh trước">
                                    <i class="fa-solid fa-chevron-left"></i>
                                </button>
                                <button class="tg-nav tg-next" onclick="slideGallery(1)" aria-label="Ảnh sau">
                                    <i class="fa-solid fa-chevron-right"></i>
                                </button>
                                <div class="tg-counter">
                                    <span id="tgCurrentIdx">1</span> / ${totalMedia}
                                </div>
                            </c:if>
                        </div>

                        <%-- ── THUMBNAIL STRIP ── --%>
                        <c:if test="${totalMedia > 1}">
                            <div class="tg-thumbs-wrap">
                                <div class="tg-thumbs" id="tgThumbs">
                                    <c:forEach var="mediaUrl" items="${mediaArray}" varStatus="loop">
                                        <c:set var="url" value="${fn:trim(mediaUrl)}" />
                                        <c:if test="${not fn:startsWith(url,'http') and not fn:startsWith(url,'/') and not fn:contains(url,'youtube') and not fn:contains(url,'youtu.be')}">
                                            <c:set var="url" value="${pageContext.request.contextPath}/assets/images/${url}" />
                                        </c:if>

                                        <div class="tg-thumb ${loop.first ? 'active' : ''}" data-index="${loop.index}" onclick="goToSlide(${loop.index})">
                                            <c:choose>
                                                <c:when test="${fn:contains(url,'youtube.com') or fn:contains(url,'youtu.be')}">
                                                    <c:set var="vid" value="${fn:substringAfter(url,'v=')}" />
                                                    <c:if test="${fn:contains(url,'youtu.be')}"><c:set var="vid" value="${fn:substringAfter(url,'youtu.be/')}" /></c:if>
                                                    <c:set var="vid" value="${fn:substring(vid,0,11)}" />
                                                    <img src="https://img.youtube.com/vi/${vid}/mqdefault.jpg" alt="video" loading="lazy">
                                                    <div class="tg-thumb-play"><i class="fa-solid fa-play"></i></div>
                                                </c:when>
                                                <c:when test="${fn:endsWith(fn:toLowerCase(url),'.mp4') or fn:endsWith(fn:toLowerCase(url),'.webm')}">
                                                    <div class="tg-thumb-video-ph"><i class="fa-solid fa-film"></i></div>
                                                    <div class="tg-thumb-play"><i class="fa-solid fa-play"></i></div>
                                                </c:when>
                                                <c:otherwise>
                                                    <img src="${url}" alt="${tour.tenTour}" loading="lazy"
                                                         onerror="this.src='https://placehold.co/160x90?text=X'">
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </c:if>
                    </div>

                    <%-- ── LIGHTBOX ── --%>
                    <div id="tgLightbox" class="tg-lightbox" onclick="closeLightboxOutside(event)">
                        <button class="tg-lb-close" onclick="closeLightbox()" aria-label="Đóng">
                            <i class="fa-solid fa-xmark"></i>
                        </button>
                        <button class="tg-lb-nav tg-lb-prev" onclick="lbNav(-1)" aria-label="Trước">
                            <i class="fa-solid fa-chevron-left"></i>
                        </button>
                        <button class="tg-lb-nav tg-lb-next" onclick="lbNav(1)" aria-label="Sau">
                            <i class="fa-solid fa-chevron-right"></i>
                        </button>
                        <div class="tg-lb-content">
                            <img id="tgLbImg" src="" alt="" draggable="false">
                        </div>
                        <div class="tg-lb-counter"><span id="tgLbCur">1</span> / <span id="tgLbTotal">1</span></div>
                    </div>
                </div>

                <!-- Lịch trình khởi hành -->
                <h5 class="fw-bold mb-3">Lịch trình khởi hành</h5>
                
                <!-- Tháng Tabs (nhỏ gọn hơn) -->
                <div class="d-flex gap-2 mb-3 flex-wrap" id="monthTabsContainer">
                    <!-- JS sẽ tự động tạo các tab tháng dựa trên data-date của các card -->
                </div>

                <!-- Thẻ Ngày Khởi Hành -->
                <div id="scheduleCardsContainer">
                    <c:choose>
                        <c:when test="${not empty tour.lichKhoiHanhs}">
                            <c:forEach var="sch" items="${tour.lichKhoiHanhs}">
                                <div class="schedule-card border rounded-3 mb-3 transition-all" 
                                     data-date="${sch.ngayKhoiHanh}" data-status="${sch.trangThai}" data-seats="${sch.soChoConLai}" 
                                     style="display: none; border-color: #e0e0e0 !important;">
                                    
                                    <!-- Top Row (Header) -->
                                    <div class="d-flex align-items-center justify-content-between px-3 py-3 cursor-pointer"
                                         onclick="const btn = this.querySelector('.select-date-btn'); if(btn && !btn.disabled) selectSchedule('${sch.ngayKhoiHanh}', btn, '${sch.tourId}');">
                                        
                                        <div class="d-flex align-items-center gap-3 w-75">
                                            <!-- Date Pill -->
                                            <div class="fw-semibold date-full-display px-3 py-1 rounded-pill" style="min-width:110px; font-size:.9rem; color:#333;"></div>
                                            
                                            <!-- Summary (Hidden when selected) -->
                                            <div class="schedule-summary d-flex gap-4 align-items-center w-100">
                                                <div class="text-muted small"><i class="fa-solid fa-ticket me-1"></i>${tour.maTour}</div>
                                                <div class="text-muted small"><i class="fa-solid fa-chair me-1"></i>Còn <span class="fw-bold text-dark">${sch.soChoConLai}</span> chỗ</div>
                                                <div class="fw-bold text-danger price-display ms-auto" style="color:#e50020!important; font-size:1.05rem;">
                                                    <fmt:formatNumber value="${not empty tour.giaGiam and tour.giaGiam > 0 ? tour.giaGiam : tour.giaTour}" type="number" groupingUsed="true"/>đ
                                                </div>
                                            </div>
                                            
                                            <!-- Selected Title (Visible when selected) -->
                                            <div class="schedule-selected-title text-muted" style="display:none; font-size:0.95rem;">
                                                <i class="fa-regular fa-clipboard me-1"></i> Thông tin tour:
                                            </div>
                                        </div>
                                        
                                        <!-- Button -->
                                        <div>
                                            <c:choose>
                                                <c:when test="${sch.trangThai == 'DA_DONG' or sch.soChoConLai <= 0}">
                                                    <button class="btn btn-secondary rounded-pill px-4 py-1 btn-sm" disabled>Đã đầy</button>
                                                </c:when>
                                                <c:otherwise>
                                                    <button type="button" class="btn rounded-pill px-4 py-1 btn-sm select-date-btn"
                                                            style="background:#f0f4ff; color:#00a3ff; border:1px solid #00a3ff;"
                                                            onclick="event.stopPropagation(); selectSchedule('${sch.ngayKhoiHanh}', this, '${sch.tourId}')">Chọn</button>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                    
                                    <!-- Expanded Details (Styled like image) -->
                                    <div class="schedule-details px-4 pb-4" style="display: none;">
                                        <hr class="mt-0 mb-4" style="border-color: #e0e0e0;">
                                        
                                        <!-- Phương tiện di chuyển -->
                                        <h6 class="fw-bold text-center mb-4" style="color:#333;">Phương tiện di chuyển</h6>
                                        <div class="row mb-5">
                                            <div class="col-6 pe-4 border-end" style="border-color: #e0e0e0 !important;">
                                                <div class="d-flex justify-content-between text-muted small mb-2">
                                                    <span>Ngày đi: <strong class="date-go-display text-dark"></strong></span>
                                                    <c:choose>
                                                        <c:when test="${not empty tour.cbDiMa}">
                                                            <span style="color:#e65100;"><i class="fa-solid fa-plane"></i> ${tour.cbDiMa}</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span style="color:#e65100;"><i class="fa-solid fa-bus"></i> Xe khách</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <div class="d-flex justify-content-between align-items-center mb-2">
                                                    <span class="fs-5">${not empty tour.cbDiGioDi ? tour.cbDiGioDi : '06:00'}</span>
                                                    <div class="flex-grow-1 mx-3 border-bottom position-relative" style="border-bottom-style: dashed !important; border-color: #adb5bd; opacity: 0.5;">
                                                        <div style="position: absolute; width: 6px; height: 6px; background: #adb5bd; border-radius: 50%; left: -3px; top: -3px;"></div>
                                                        <div style="position: absolute; width: 6px; height: 6px; background: #adb5bd; border-radius: 50%; right: -3px; top: -3px;"></div>
                                                    </div>
                                                    <span class="fs-5">${not empty tour.cbDiGioDi ? '...' : '19:00'}</span>
                                                </div>
                                            </div>
                                            <div class="col-6 ps-4">
                                                <div class="d-flex justify-content-between text-muted small mb-2">
                                                    <span>Ngày về: <strong class="date-return-display text-dark"></strong></span>
                                                    <c:choose>
                                                        <c:when test="${not empty tour.cbDiMa}">
                                                            <span style="color:#e65100;"><i class="fa-solid fa-plane"></i> ${not empty tour.cbVeMa ? tour.cbVeMa : tour.cbDiMa}</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span style="color:#e65100;"><i class="fa-solid fa-bus"></i> Xe khách</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <div class="d-flex justify-content-between align-items-center mb-2">
                                                    <span class="fs-5">${not empty tour.cbVeGioDi ? tour.cbVeGioDi : '19:00'}</span>
                                                    <div class="flex-grow-1 mx-3 border-bottom position-relative" style="border-bottom-style: dashed !important; border-color: #adb5bd; opacity: 0.5;">
                                                        <div style="position: absolute; width: 6px; height: 6px; background: #adb5bd; border-radius: 50%; left: -3px; top: -3px;"></div>
                                                        <div style="position: absolute; width: 6px; height: 6px; background: #adb5bd; border-radius: 50%; right: -3px; top: -3px;"></div>
                                                    </div>
                                                    <span class="fs-5">${not empty tour.cbVeGioDi ? '...' : '06:00'}</span>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <hr class="mb-4" style="border-color: #e0e0e0;">
                                        
                                        <!-- Giá combo -->
                                        <h6 class="fw-bold text-center mb-4" style="color:#333;">Giá chuyến đi</h6>
                                        <div class="row mb-5">
                                            <div class="col-6 pe-4 border-end" style="border-color: #e0e0e0 !important;">
                                                <div class="d-flex justify-content-between align-items-center mb-3">
                                                    <div>
                                                        <div class="fw-bold text-dark">Người lớn</div>
                                                        <div class="small text-muted" style="font-size: 0.8rem;">(Từ 12 tuổi trở lên)</div>
                                                    </div>
                                                    <div class="fw-bold fs-6" style="color: #e50020;">
                                                        <c:if test="${not empty tour.giaGiam and tour.giaGiam > 0}"><del class="text-muted small fw-normal"><fmt:formatNumber value="${tour.giaTour}" type="number" groupingUsed="true" />đ</del> </c:if>
                                                        <fmt:formatNumber value="${not empty tour.giaGiam and tour.giaGiam > 0 ? tour.giaGiam : tour.giaTour}" type="number" groupingUsed="true" />đ
                                                    </div>
                                                </div>
                                                <div class="d-flex justify-content-between align-items-center mb-3">
                                                    <div>
                                                        <div class="fw-bold text-dark">Trẻ em</div>
                                                        <div class="small text-muted" style="font-size: 0.8rem;">(Từ 5 đến 11 tuổi)</div>
                                                    </div>
                                                    <div class="fw-bold fs-6" style="color: #e50020;"><fmt:formatNumber value="${tour.giaTreEm}" type="number" groupingUsed="true" />đ</div>
                                                </div>
                                            </div>
                                            <div class="col-6 ps-4">
                                                <div class="d-flex justify-content-between align-items-center mb-3">
                                                    <div>
                                                        <div class="fw-bold text-dark">Em bé</div>
                                                        <div class="small text-muted" style="font-size: 0.8rem;">(Dưới 2 tuổi)</div>
                                                    </div>
                                                    <div class="fw-bold fs-6" style="color: #e50020;"><fmt:formatNumber value="${tour.giaEmBe}" type="number" groupingUsed="true" />đ</div>
                                                </div>
                                                <div class="d-flex justify-content-between align-items-center mb-3">
                                                    <div>
                                                        <div class="fw-bold text-dark">Phụ thu phòng đơn</div>
                                                    </div>
                                                    <div class="fw-bold fs-6" style="color: #e50020;"><fmt:formatNumber value="${tour.phuThuPhongDon}" type="number" groupingUsed="true" />đ</div>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <hr class="mb-4" style="border-color: #e0e0e0;">
                                        
                                        <!-- Thông tin thêm -->
                                        <h6 class="fw-bold text-center mb-4" style="color:#333;">Thông tin thêm</h6>
                                        <div class="row">
                                            <div class="col-6 pe-4 border-end" style="border-color: #e0e0e0 !important;">
                                                <div class="fw-bold mb-2 text-dark">Địa điểm tập trung:</div>
                                                <div class="text-muted" style="font-size: 0.9rem;">${tour.diemKhoiHanh != null ? tour.diemKhoiHanh : 'Đang cập nhật'}</div>
                                            </div>
                                            <div class="col-6 ps-4">
                                                <div class="fw-bold mb-2 text-dark">Địa điểm khách sạn:</div>
                                                <div class="text-muted" style="font-size: 0.9rem;">${tour.diemDen != null ? tour.diemDen : 'Đang cập nhật'}</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <!-- Fallback for single date (old style) -->
                            <div class="schedule-card border rounded-3 mb-3 selected transition-all" 
                                 data-date="${tour.ngayKhoiHanh}" data-seats="${tour.soChoConLai}" 
                                 style="border-color:#00a3ff!important; border-width: 2px !important;">
                                <div class="d-flex align-items-center justify-content-between px-3 py-3 cursor-pointer"
                                     onclick="const btn = this.querySelector('.select-date-btn'); if(btn && !btn.disabled) selectSchedule('${tour.ngayKhoiHanh}', btn);">
                                    
                                    <div class="d-flex align-items-center gap-3 w-75">
                                        <!-- Date Pill -->
                                        <div class="fw-semibold date-full-display bg-primary bg-opacity-10 px-3 py-1 rounded-pill" style="min-width:110px; font-size:.9rem; color:#00a3ff;"></div>
                                        
                                        <!-- Summary (Hidden when selected) -->
                                        <div class="schedule-summary d-flex gap-4 align-items-center w-100" style="display:none !important;">
                                            <div class="text-muted small"><i class="fa-solid fa-ticket me-1"></i>${tour.maTour}</div>
                                            <div class="text-muted small"><i class="fa-solid fa-chair me-1"></i>Còn <span class="fw-bold text-dark">${tour.soChoConLai}</span> chỗ</div>
                                            <div class="fw-bold text-danger price-display ms-auto" style="color:#e50020!important; font-size:1.05rem;">
                                                <fmt:formatNumber value="${not empty tour.giaGiam and tour.giaGiam > 0 ? tour.giaGiam : tour.giaTour}" type="number" groupingUsed="true"/>đ
                                            </div>
                                        </div>
                                        
                                        <!-- Selected Title (Visible when selected) -->
                                        <div class="schedule-selected-title text-muted" style="display:block; font-size:0.95rem;">
                                            <i class="fa-regular fa-clipboard me-1"></i> Thông tin tour:
                                        </div>
                                    </div>
                                    
                                    <!-- Button -->
                                    <div>
                                        <button type="button" class="btn btn-primary rounded-pill px-4 py-1 btn-sm select-date-btn"
                                                style="background:#00a3ff; border:1px solid #00a3ff;"
                                                onclick="event.stopPropagation(); selectSchedule('${tour.ngayKhoiHanh}', this)">Đang chọn</button>
                                    </div>
                                </div>
                                
                                <!-- Expanded Details (Styled like image) -->
                                <div class="schedule-details px-4 pb-4" style="display: block;">
                                    <hr class="mt-0 mb-4" style="border-color: #e0e0e0;">
                                    
                                    <!-- Phương tiện di chuyển -->
                                    <h6 class="fw-bold text-center mb-4" style="color:#333;">Phương tiện di chuyển</h6>
                                    <div class="row mb-5">
                                        <div class="col-6 pe-4 border-end" style="border-color: #e0e0e0 !important;">
                                            <div class="d-flex justify-content-between text-muted small mb-2">
                                                <span>Ngày đi: <strong class="date-go-display text-dark"></strong></span>
                                                <c:choose>
                                                    <c:when test="${not empty tour.cbDiMa}">
                                                        <span style="color:#e65100;"><i class="fa-solid fa-plane"></i> ${tour.cbDiMa}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span style="color:#e65100;"><i class="fa-solid fa-bus"></i> Xe khách</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="d-flex justify-content-between align-items-center mb-2">
                                                <span class="fs-5">${not empty tour.cbDiGioDi ? tour.cbDiGioDi : '06:00'}</span>
                                                <div class="flex-grow-1 mx-3 border-bottom position-relative" style="border-bottom-style: dashed !important; border-color: #adb5bd; opacity: 0.5;">
                                                    <div style="position: absolute; width: 6px; height: 6px; background: #adb5bd; border-radius: 50%; left: -3px; top: -3px;"></div>
                                                    <div style="position: absolute; width: 6px; height: 6px; background: #adb5bd; border-radius: 50%; right: -3px; top: -3px;"></div>
                                                </div>
                                                <span class="fs-5">${not empty tour.cbDiGioDi ? '...' : '19:00'}</span>
                                            </div>
                                        </div>
                                        <div class="col-6 ps-4">
                                            <div class="d-flex justify-content-between text-muted small mb-2">
                                                <span>Ngày về: <strong class="date-return-display text-dark"></strong></span>
                                                <c:choose>
                                                    <c:when test="${not empty tour.cbDiMa}">
                                                        <span style="color:#e65100;"><i class="fa-solid fa-plane"></i> ${not empty tour.cbVeMa ? tour.cbVeMa : tour.cbDiMa}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span style="color:#e65100;"><i class="fa-solid fa-bus"></i> Xe khách</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="d-flex justify-content-between align-items-center mb-2">
                                                <span class="fs-5">${not empty tour.cbVeGioDi ? tour.cbVeGioDi : '19:00'}</span>
                                                <div class="flex-grow-1 mx-3 border-bottom position-relative" style="border-bottom-style: dashed !important; border-color: #adb5bd; opacity: 0.5;">
                                                    <div style="position: absolute; width: 6px; height: 6px; background: #adb5bd; border-radius: 50%; left: -3px; top: -3px;"></div>
                                                    <div style="position: absolute; width: 6px; height: 6px; background: #adb5bd; border-radius: 50%; right: -3px; top: -3px;"></div>
                                                </div>
                                                <span class="fs-5">${not empty tour.cbVeGioDi ? '...' : '06:00'}</span>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <hr class="mb-4" style="border-color: #e0e0e0;">
                                    
                                    <!-- Giá combo -->
                                    <h6 class="fw-bold text-center mb-4" style="color:#333;">Giá chuyến đi</h6>
                                    <div class="row mb-5">
                                        <div class="col-6 pe-4 border-end" style="border-color: #e0e0e0 !important;">
                                            <div class="d-flex justify-content-between align-items-center mb-3">
                                                <div>
                                                    <div class="fw-bold text-dark">Người lớn</div>
                                                    <div class="small text-muted" style="font-size: 0.8rem;">(Từ 12 tuổi trở lên)</div>
                                                </div>
                                                <div class="fw-bold fs-6" style="color: #e50020;">
                                                    <c:if test="${not empty tour.giaGiam and tour.giaGiam > 0}"><del class="text-muted small fw-normal"><fmt:formatNumber value="${tour.giaTour}" type="number" groupingUsed="true" />đ</del> </c:if>
                                                    <fmt:formatNumber value="${not empty tour.giaGiam and tour.giaGiam > 0 ? tour.giaGiam : tour.giaTour}" type="number" groupingUsed="true" />đ
                                                </div>
                                            </div>
                                            <div class="d-flex justify-content-between align-items-center mb-3">
                                                <div>
                                                    <div class="fw-bold text-dark">Trẻ em</div>
                                                    <div class="small text-muted" style="font-size: 0.8rem;">(Từ 5 đến 11 tuổi)</div>
                                                </div>
                                                <div class="fw-bold fs-6" style="color: #e50020;"><fmt:formatNumber value="${tour.giaTreEm}" type="number" groupingUsed="true" />đ</div>
                                            </div>
                                        </div>
                                        <div class="col-6 ps-4">
                                            <div class="d-flex justify-content-between align-items-center mb-3">
                                                <div>
                                                    <div class="fw-bold text-dark">Em bé</div>
                                                    <div class="small text-muted" style="font-size: 0.8rem;">(Dưới 2 tuổi)</div>
                                                </div>
                                                <div class="fw-bold fs-6" style="color: #e50020;"><fmt:formatNumber value="${tour.giaEmBe}" type="number" groupingUsed="true" />đ</div>
                                            </div>
                                            <div class="d-flex justify-content-between align-items-center mb-3">
                                                <div>
                                                    <div class="fw-bold text-dark">Phụ thu phòng đơn</div>
                                                </div>
                                                <div class="fw-bold fs-6" style="color: #e50020;"><fmt:formatNumber value="${tour.phuThuPhongDon}" type="number" groupingUsed="true" />đ</div>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <hr class="mb-4" style="border-color: #e0e0e0;">
                                    
                                    <!-- Thông tin thêm -->
                                    <h6 class="fw-bold text-center mb-4" style="color:#333;">Thông tin thêm</h6>
                                    <div class="row">
                                        <div class="col-6 pe-4 border-end" style="border-color: #e0e0e0 !important;">
                                            <div class="fw-bold mb-2 text-dark">Địa điểm tập trung:</div>
                                            <div class="text-muted" style="font-size: 0.9rem;">${tour.diemKhoiHanh != null ? tour.diemKhoiHanh : 'Đang cập nhật'}</div>
                                        </div>
                                        <div class="col-6 ps-4">
                                            <div class="fw-bold mb-2 text-dark">Địa điểm khách sạn:</div>
                                            <div class="text-muted" style="font-size: 0.9rem;">${tour.diemDen != null ? tour.diemDen : 'Đang cập nhật'}</div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>

                </div>
                
                <!-- THÔNG TIN CHI TIẾT (TABS) ĐƯỢC CHUYỂN VÀO ĐÂY -->
                <div class="mb-5 mt-5">
                    <h3 class="fw-bold mb-3 text-danger font-italic" style="font-style: italic;">Điểm nổi bật:</h3>
                    <div class="p-3" style="font-size: 1.05rem;">
                        ${tour.moTa != null ? tour.moTa : '<ul><li>Chưa có mô tả chi tiết cho tour này.</li></ul>'}
                    </div>
                </div>
                
                <ul class="nav nav-tabs mt-4 mb-4 border-bottom-0" id="tourTab" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active fw-bold border-0 bg-transparent fs-5 px-4" id="itinerary-tab" data-bs-toggle="tab" data-bs-target="#itinerary" type="button" role="tab" aria-controls="itinerary" aria-selected="true" style="color: #333; border-bottom: 3px solid #0d6efd !important;">Lịch trình</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link fw-bold border-0 bg-transparent fs-5 px-4 text-muted" id="services-tab" data-bs-toggle="tab" data-bs-target="#services" type="button" role="tab" aria-controls="services" aria-selected="false">Dịch vụ</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link fw-bold border-0 bg-transparent fs-5 px-4 text-muted" id="policy-tab" data-bs-toggle="tab" data-bs-target="#policy" type="button" role="tab" aria-controls="policy" aria-selected="false">Chính sách & Phụ thu</button>
                    </li>
                </ul>

                <div class="tab-content" id="tourTabContent">
                    <!-- Tab Lịch trình -->
                    <div class="tab-pane fade show active" id="itinerary" role="tabpanel" aria-labelledby="itinerary-tab">
                        <c:if test="${not empty itineraries}">
                            <div class="bg-white rounded-4 shadow-sm border border-light overflow-hidden">
                                <c:forEach var="it" items="${itineraries}" varStatus="loop">
                                    <div class="p-3 cursor-pointer transition-all ${!loop.last ? 'border-bottom' : ''}" 
                                         data-bs-toggle="modal" data-bs-target="#itineraryModal" onclick="scrollToModalDay(${loop.index})"
                                         onmouseover="this.style.backgroundColor='#f8fafc'" onmouseout="this.style.backgroundColor='transparent'">
                                        <div class="d-flex align-items-center w-100">
                                            <div class="me-3 text-primary d-flex align-items-center justify-content-center rounded-pill flex-shrink-0 fw-bold" style="background-color: #e0f2fe; padding: 6px 14px; white-space: nowrap;">
                                                Ngày ${it.ngayThu}
                                            </div>
                                            <div class="flex-grow-1">
                                                <c:set var="cleanTitle" value="${it.tieuDe}" />
                                                <c:if test="${fn:contains(cleanTitle, ': ')}">
                                                    <c:set var="cleanTitle" value="${fn:substringAfter(cleanTitle, ': ')}" />
                                                </c:if>
                                                <div class="mb-1 fw-bold" style="font-size: 1.05rem; color: #1e293b;">${cleanTitle}</div>
                                                <div class="text-muted fw-normal" style="font-size: 0.85rem;"><i class="fa-solid fa-utensils me-1"></i>${not empty it.buaAn ? it.buaAn : 'Theo thực tế'}</div>
                                            </div>
                                            <div class="text-muted ms-3">
                                                <i class="fa-solid fa-chevron-right"></i>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:if>
                        <c:if test="${empty itineraries}">
                            <div class="alert alert-light border">Đang cập nhật lịch trình chi tiết.</div>
                        </c:if>
                    </div>

                    <!-- Tab Dịch vụ -->
                    <div class="tab-pane fade" id="services" role="tabpanel" aria-labelledby="services-tab">
                        <div class="row g-4">
                            <div class="col-md-6">
                                <div class="card border-0 bg-light rounded-4 p-4 h-100 shadow-sm">
                                    <h5 class="fw-bold text-success mb-3"><i class="fa-solid fa-circle-check me-2"></i>Bao gồm</h5>
                                    <p class="mb-0 lh-lg" style="white-space: pre-line;">${tour.dichVuBaoGom != null && !tour.dichVuBaoGom.isEmpty() ? tour.dichVuBaoGom : 'Đang cập nhật'}</p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="card border-0 bg-light rounded-4 p-4 h-100 shadow-sm">
                                    <h5 class="fw-bold text-danger mb-3"><i class="fa-solid fa-circle-xmark me-2"></i>Không bao gồm</h5>
                                    <p class="mb-0 lh-lg" style="white-space: pre-line;">${tour.dichVuKhongBaoGom != null && !tour.dichVuKhongBaoGom.isEmpty() ? tour.dichVuKhongBaoGom : 'Đang cập nhật'}</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Tab Chính sách & Phụ thu -->
                    <div class="tab-pane fade" id="policy" role="tabpanel" aria-labelledby="policy-tab">
                        <div class="card border-0 bg-light rounded-4 p-4 mb-4 shadow-sm">
                            <h5 class="fw-bold text-warning text-dark mb-3"><i class="fa-solid fa-coins me-2"></i>Phụ thu</h5>
                            <p class="mb-0 lh-lg" style="white-space: pre-line;">${tour.phuThu != null && !tour.phuThu.isEmpty() ? tour.phuThu : 'Không có phụ thu'}</p>
                        </div>
                        <div class="card border-0 bg-light rounded-4 p-4 shadow-sm">
                            <h5 class="fw-bold text-info text-dark mb-3"><i class="fa-solid fa-file-contract me-2"></i>Chính sách hoàn hủy</h5>
                            <p class="mb-0 lh-lg" style="white-space: pre-line;">${tour.chinhSachHuy != null && !tour.chinhSachHuy.isEmpty() ? tour.chinhSachHuy : 'Áp dụng chính sách hoàn hủy tiêu chuẩn của TourBooking'}</p>
                        </div>
                    </div>
                </div>
            </div> <!-- Kết thúc col-lg-8 -->



            <!-- PHẢI: Sticky Sidebar Đặt Tour -->
            <div class="col-lg-4">
                <div class="position-sticky bg-light p-4 rounded-4 shadow-sm border" style="top: 80px; max-height: calc(100vh - 100px); overflow-y: auto; scrollbar-width: thin;">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <div>
                            <span class="text-muted small">Giá:</span>
                            <span class="text-primary fs-3 fw-bold ms-1" style="color: #004e9c !important;" id="displayPriceSidebar">
                                <c:if test="${not empty tour.giaGiam and tour.giaGiam > 0}"><del class="text-muted fs-6 fw-normal me-2"><fmt:formatNumber value="${tour.giaTour}" type="number" groupingUsed="true" />đ</del></c:if>
                                <fmt:formatNumber value="${not empty tour.giaGiam and tour.giaGiam > 0 ? tour.giaGiam : tour.giaTour}" type="number" groupingUsed="true" />đ
                            </span>
                        </div>
                        <div class="bg-primary bg-opacity-10 text-primary rounded-pill px-3 py-1 fw-bold" style="color: #004e9c !important; font-size: 0.9rem;">
                            <span id="displaySidebarDate"></span>
                        </div>
                    </div>

                    <div class="d-flex flex-column gap-3 mb-4 small text-dark">
                        <div class="d-flex justify-content-between">
                            <span><i class="fa-solid fa-ticket w-20px text-center me-2 text-muted"></i> Mã tour:</span>
                            <span class="text-primary fw-bold text-end" style="color: #004e9c !important;">${tour.maTour}</span>
                        </div>
                        <div class="d-flex justify-content-between">
                            <span><i class="fa-regular fa-compass w-20px text-center me-2 text-muted"></i> Khởi hành:</span>
                            <span class="text-primary text-end" style="color: #004e9c !important;">${tour.diemKhoiHanh != null && !tour.diemKhoiHanh.isEmpty() ? tour.diemKhoiHanh : 'Đang cập nhật'}</span>
                        </div>
                        <div class="d-flex justify-content-between">
                            <span><i class="fa-regular fa-clock w-20px text-center me-2 text-muted"></i> Thời gian:</span>
                            <span class="text-primary text-end" style="color: #004e9c !important;">${tour.soNgay} ngày <c:if test="${tour.soNgay > 1}">${tour.soNgay - 1} đêm</c:if></span>
                        </div>
                        <div class="d-flex justify-content-between">
                            <span><i class="fa-solid fa-chair w-20px text-center me-2 text-muted"></i> Số chỗ còn:</span>
                            <span class="text-primary text-end" style="color: #004e9c !important;">Còn <span id="displaySeats">${tour.soChoConLai}</span> chỗ</span>
                        </div>

                    </div>

                    <!-- Auto discount badge -->
                    <c:if test="${not empty tierPromoName}">
                        <div class="alert alert-success py-2 small mb-3 rounded-3" style="background-color: #d1e7dd; border-color: #badbcc; color: #0f5132;">
                            <i class="fa-solid fa-tag me-1"></i>
                            <strong>${tierPromoName}:</strong>
                            Giảm <span id="tierDiscountDisplay">0 đ</span>
                        </div>
                    </c:if>

                    <c:choose>
                        <c:when test="${tour.soChoConLai > 0 && tour.trangThai == 'MO_BAN'}">
                            <form action="${pageContext.request.contextPath}/customer/booking" method="post" id="bookingForm">
                                <input type="hidden" name="tourId" value="${tour.id}">
                                <input type="hidden" name="maKhuyenMai" id="maKhuyenMaiInput" value="">
                                <input type="hidden" name="giamGia" id="giamGiaInput" value="0">
                                <input type="hidden" name="ngayKhoiHanh" id="ngayKhoiHanhInput" value="${tour.ngayKhoiHanh}">
                                
                                <c:if test="${not empty param.error}">
                                    <div class="alert alert-danger py-2 small mb-3 rounded-3">
                                        <i class="fa-solid fa-circle-exclamation me-1"></i> ${param.error}
                                    </div>
                                </c:if>
                                
                                <div class="p-3 bg-white rounded-3 border mb-3">
                                    <div class="d-flex justify-content-between align-items-center mb-2">
                                        <div class="small fw-bold">Người lớn</div>
                                        <div class="input-group input-group-sm w-auto">
                                            <button class="btn btn-outline-secondary px-2" type="button" onclick="updateQty('slNguoiLon', -1)">-</button>
                                            <input type="number" name="slNguoiLon" id="slNguoiLon" class="form-control text-center fw-bold border-secondary px-0" style="width: 40px;" value="1" min="1" max="${tour.soChoConLai}" required oninput="updatePrice()" readonly>
                                            <button class="btn btn-outline-secondary px-2" type="button" onclick="updateQty('slNguoiLon', 1)">+</button>
                                        </div>
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center mb-2">
                                        <div class="small fw-bold">Trẻ em</div>
                                        <div class="input-group input-group-sm w-auto">
                                            <button class="btn btn-outline-secondary px-2" type="button" onclick="updateQty('slTreEm', -1)">-</button>
                                            <input type="number" name="slTreEm" id="slTreEm" class="form-control text-center fw-bold border-secondary px-0" style="width: 40px;" value="0" min="0" oninput="updatePrice()" readonly>
                                            <button class="btn btn-outline-secondary px-2" type="button" onclick="updateQty('slTreEm', 1)">+</button>
                                        </div>
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div class="small fw-bold">Em bé</div>
                                        <div class="input-group input-group-sm w-auto">
                                            <button class="btn btn-outline-secondary px-2" type="button" onclick="updateQty('slEmBe', -1)">-</button>
                                            <input type="number" name="slEmBe" id="slEmBe" class="form-control text-center fw-bold border-secondary px-0" style="width: 40px;" value="0" min="0" oninput="updatePrice()" readonly>
                                            <button class="btn btn-outline-secondary px-2" type="button" onclick="updateQty('slEmBe', 1)">+</button>
                                        </div>
                                    </div>
                                </div>
                                


                                <div id="groupDiscountMsg" class="small mb-3 text-success d-none"></div>
                                
                                <!-- Promo code -->
                                <div class="mb-3">
                                    <div class="input-group">
                                        <input type="text" id="promoCode" class="form-control text-uppercase form-control-sm" placeholder="Mã khuyến mãi">
                                        <button type="button" class="btn btn-outline-primary btn-sm" onclick="applyPromo()">Áp dụng</button>
                                    </div>
                                    <div id="promoMsg" class="small mt-1"></div>
                                </div>
                                
                                <button type="submit" class="btn text-white w-100 py-3 fw-bold fs-5 shadow-sm rounded-pill mt-2" style="background-color: #e50020;">Đặt ngay</button>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <button class="btn btn-secondary w-100 py-3 fw-bold fs-5 rounded-pill mt-2" disabled>Tạm hết chỗ</button>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ===== REVIEWS SECTION ===== -->
<section class="py-5 bg-light">
    <div class="container">
        <h3 class="fw-bold mb-4"><i class="fa-solid fa-star text-warning me-2"></i>Đánh giá từ khách hàng</h3>

        <!-- Review Summary -->
        <div class="row align-items-center mb-4">
            <div class="col-auto text-center">
                <div class="display-3 fw-bold text-warning" id="avgRatingDisplay">
                    <c:choose><c:when test="${reviewCount > 0}">${String.format('%.1f', avgRating)}</c:when><c:otherwise>0,0</c:otherwise></c:choose>
                </div>
                <div id="avgStarsDisplay">
                    <c:forEach begin="1" end="5" var="s">
                        <i class="fa-${s <= avgRating ? 'solid' : 'regular'} fa-star text-warning"></i>
                    </c:forEach>
                </div>
                <div class="small text-muted" id="reviewCountDisplay">${reviewCount} đánh giá</div>
            </div>
        </div>

        <!-- Form Đánh giá (cho phép mọi user đã đăng nhập, và có thể sửa lại đánh giá cũ) -->
        <c:if test="${not empty sessionScope.user}">
            <c:set var="userStar" value="${not empty userReview ? userReview.soSao : 5}" />
            <div class="card border-0 shadow-sm rounded-4 p-4 mb-4" style="background: linear-gradient(135deg,#fffde7,#fff8e1);">
                <h5 class="fw-bold mb-3"><i class="fa-solid fa-pen-to-square text-warning me-2"></i>${not empty userReview ? 'Cập nhật đánh giá của bạn' : 'Gửi đánh giá của bạn'}</h5>
                <div id="reviewAlert" class="alert alert-success rounded-3 ${param.review == 'success' ? '' : 'd-none'}">Cảm ơn bạn đã gửi đánh giá!</div>
                <form id="reviewForm" action="${pageContext.request.contextPath}/review" method="post">
                    <input type="hidden" name="tourId" value="${tour.id}">
                    <div class="mb-3">
                        <label class="form-label fw-bold">Đánh giá sao <span class="text-danger">*</span></label>
                        <div class="star-rating d-flex gap-2" id="starRating">
                            <c:forEach begin="1" end="5" var="s">
                                <i class="fa-${s <= userStar ? 'solid' : 'regular'} fa-star fs-3 text-warning" style="cursor:pointer;" data-val="${s}" onclick="setStar(${s})"></i>
                            </c:forEach>
                        </div>
                        <input type="hidden" name="soSao" id="soSaoInput" value="${userStar}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Nhận xét</label>
                        <textarea name="nhanXet" class="form-control rounded-3" rows="3" placeholder="Chia sẻ trải nghiệm của bạn về chuyến đi này...">${not empty userReview ? userReview.nhanXet : ''}</textarea>
                    </div>
                    <button type="submit" id="submitReviewBtn" class="btn btn-warning fw-bold px-4 rounded-pill">${not empty userReview ? 'Cập nhật đánh giá' : 'Gửi đánh giá'}</button>
                </form>
            </div>
            <script>
            document.getElementById('reviewForm').addEventListener('submit', function(e) {
                e.preventDefault();
                const formData = new FormData(this);
                fetch(this.action, {
                    method: 'POST',
                    body: new URLSearchParams(formData),
                    headers: {
                        'X-Requested-With': 'XMLHttpRequest',
                        'Content-Type': 'application/x-www-form-urlencoded'
                    }
                })
                .then(response => response.json())
                .then(data => {
                    let alertDiv = document.getElementById('reviewAlert');
                    alertDiv.classList.remove('d-none');
                    
                    if (data.success) {
                        alertDiv.classList.remove('alert-danger');
                        alertDiv.classList.add('alert-success');
                        alertDiv.innerHTML = '✅ Cảm ơn bạn đã gửi đánh giá thành công!';
                        document.getElementById('submitReviewBtn').innerText = 'Cập nhật đánh giá';
                        
                        // Cập nhật thống kê sao phía trên
                        let avgStr = parseFloat(data.avgRating).toFixed(1).replace('.', ',');
                        document.getElementById('avgRatingDisplay').innerText = avgStr;
                        document.getElementById('reviewCountDisplay').innerText = data.reviewCount + ' đánh giá';
                        
                        let topStarsHtml = '';
                        for(let i=1; i<=5; i++) {
                            topStarsHtml += `<i class="fa-\${i <= Math.round(data.avgRating) ? 'solid' : 'regular'} fa-star text-warning"></i> `;
                        }
                        document.getElementById('avgStarsDisplay').innerHTML = topStarsHtml;
                        
                        // Cập nhật danh sách bên dưới
                        let userStarsHtml = '';
                        for(let i=1; i<=5; i++) {
                            userStarsHtml += `<i class="fa-\${i <= data.soSao ? 'solid' : 'regular'} fa-star" style="color:#f59e0b;"></i> `;
                        }
                        
                        let userCard = document.getElementById('review-card-' + data.taiKhoanId);
                        if (userCard) {
                            userCard.querySelector('.review-stars').innerHTML = userStarsHtml;
                            userCard.querySelector('.review-text').innerText = data.nhanXet || 'Không có nhận xét';
                        } else {
                            let listContainer = document.getElementById('reviewListContainer');
                            if (listContainer) {
                                let emptyMsg = document.getElementById('emptyReviewMsg');
                                if (emptyMsg) emptyMsg.remove();
                                
                                let newRow = document.createElement('div');
                                newRow.className = 'col-md-6';
                                newRow.innerHTML = `
                                    <div class="card border-0 shadow-sm rounded-4 p-4 h-100" id="review-card-\${data.taiKhoanId}">
                                        <div class="d-flex justify-content-between align-items-center mb-2">
                                            <div class="fw-bold">\${data.tenNguoiDung}</div>
                                            <div class="review-stars">\${userStarsHtml}</div>
                                        </div>
                                        <p class="mb-1 text-muted review-text">\${data.nhanXet || 'Không có nhận xét'}</p>
                                        <small class="text-muted">Vừa xong</small>
                                    </div>
                                `;
                                let rowG3 = listContainer.querySelector('.row.g-3');
                                if (!rowG3) {
                                    rowG3 = document.createElement('div');
                                    rowG3.className = 'row g-3';
                                    listContainer.appendChild(rowG3);
                                }
                                rowG3.insertBefore(newRow, rowG3.firstChild);
                            }
                        }
                    } else {
                        alertDiv.classList.remove('alert-success');
                        alertDiv.classList.add('alert-danger');
                        alertDiv.innerHTML = '❌ ' + (data.message || 'Có lỗi xảy ra, vui lòng thử lại!');
                    }
                })
                .catch(error => {
                    let alertDiv = document.getElementById('reviewAlert');
                    alertDiv.classList.remove('d-none', 'alert-success');
                    alertDiv.classList.add('alert-danger');
                    alertDiv.innerHTML = '❌ Lỗi kết nối tới máy chủ!';
                });
            });

            function setStar(s) {
                document.getElementById('soSaoInput').value = s;
                let stars = document.querySelectorAll('#starRating i');
                stars.forEach(star => {
                    if(parseInt(star.getAttribute('data-val')) <= s) {
                        star.classList.remove('fa-regular');
                        star.classList.add('fa-solid');
                    } else {
                        star.classList.remove('fa-solid');
                        star.classList.add('fa-regular');
                    }
                });
            }
            </script>
        </c:if>

        <!-- Danh sách đánh giá -->
        <div id="reviewListContainer">
            <c:choose>
                <c:when test="${not empty reviews}">
                    <div class="row g-3">
                        <c:forEach var="rv" items="${reviews}">
                            <div class="col-md-6">
                                <div class="card border-0 shadow-sm rounded-4 p-4 h-100" id="review-card-${rv.taiKhoanId}">
                                    <div class="d-flex justify-content-between align-items-center mb-2">
                                        <div class="fw-bold">${rv.tenNguoiDung}</div>
                                        <div class="review-stars">
                                            <c:forEach begin="1" end="5" var="s">
                                                <i class="fa-${s <= rv.soSao ? 'solid' : 'regular'} fa-star" style="color:#f59e0b;"></i>
                                            </c:forEach>
                                        </div>
                                    </div>
                                    <p class="mb-1 text-muted review-text">${empty rv.nhanXet ? 'Không có nhận xét' : rv.nhanXet}</p>
                                    <small class="text-muted">
                                        <fmt:formatDate value="${rv.ngayDanhGia}" pattern="dd/MM/yyyy"/>
                                    </small>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div id="emptyReviewMsg" class="text-center text-muted py-4">
                        <i class="fa-regular fa-face-smile fa-3x mb-3"></i>
                        <p>Chưa có đánh giá nào. Hãy là người đầu tiên đánh giá tour này!</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>

<style>
    .itinerary-content img { max-width: 100%; height: auto; display: block; margin: 15px auto; border-radius: 4px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
    .itinerary-content strong { color: #d32f2f; }
    .thumbnail-img:hover { border-color: #0d6efd !important; }
    .nav-tabs .nav-link.active { color: #0d6efd !important; background: transparent !important; }
    .nav-tabs .nav-link:hover { color: #0d6efd !important; border-color: transparent !important; }
</style>
<script>
    // Tab nav
    document.addEventListener("DOMContentLoaded", function() {
        const tabs = document.querySelectorAll('.nav-tabs .nav-link');
        tabs.forEach(tab => {
            tab.addEventListener('click', function() {
                tabs.forEach(t => { t.style.borderBottom = 'none'; t.classList.add('text-muted'); });
                this.style.borderBottom = '3px solid #0d6efd';
                this.classList.remove('text-muted');
            });
        });

        const soNgay = parseInt("${tour.soNgay}") || 1;
        const dayOfWeek = ["CN", "T2", "T3", "T4", "T5", "T6", "T7"];
        
        // 1. Process all schedule cards
        const cards = document.querySelectorAll('.schedule-card');
        const months = new Set();
        let firstAvailableCard = null;
        
        cards.forEach(card => {
            const dateStr = card.getAttribute('data-date');
            if (!dateStr || dateStr.trim() === "") return;
            
            let parts = dateStr.split(/[-/]/);
            let startDate;
            if (parts.length >= 3) {
                if (parts[0].length === 4) { // yyyy-mm-dd
                    startDate = new Date(parts[0], parts[1] - 1, parts[2].substring(0, 2));
                } else { // dd-mm-yyyy
                    startDate = new Date(parts[2].substring(0, 4), parts[1] - 1, parts[0]);
                }
                
                if (!isNaN(startDate.getTime())) {
                    const dayStr = dayOfWeek[startDate.getDay()];
                    const formattedDate = startDate.getDate().toString().padStart(2, '0') + "/" + (startDate.getMonth() + 1).toString().padStart(2, '0') + "/" + startDate.getFullYear();
                    const monthYear = (startDate.getMonth() + 1) + "-" + startDate.getFullYear();
                    
                    months.add(monthYear);
                    card.setAttribute('data-month', monthYear);
                    
                    // Populate texts in card
                    const fullStr = dayStr + ", " + formattedDate;
                    const fullDisplay = card.querySelector('.date-full-display');
                    if(fullDisplay) fullDisplay.textContent = fullStr;
                    
                    const goDisplay = card.querySelector('.date-go-display');
                    if(goDisplay) goDisplay.textContent = formattedDate;
                    
                    let returnDate = new Date(startDate);
                    returnDate.setDate(returnDate.getDate() + soNgay - 1);
                    const retDateStr = returnDate.getDate().toString().padStart(2, '0') + "/" + (returnDate.getMonth() + 1).toString().padStart(2, '0') + "/" + returnDate.getFullYear();
                    
                    const returnDisplay = card.querySelector('.date-return-display');
                    if(returnDisplay) returnDisplay.textContent = retDateStr;
                    
                    if (!firstAvailableCard && !card.querySelector('button[disabled]')) {
                        firstAvailableCard = card;
                    }
                }
            }
        });
        
        // 2. Render Tabs
        const tabContainer = document.getElementById('monthTabsContainer');
        if (tabContainer && months.size > 0) {
            tabContainer.innerHTML = '';
            Array.from(months).sort((a,b) => {
                let [m1,y1] = a.split('-'); let [m2,y2] = b.split('-');
                return new Date(y1, m1-1) - new Date(y2, m2-1);
            }).forEach((my, idx) => {
                let [m, y] = my.split('-');
                let btn = document.createElement('button');
                btn.className = 'btn rounded-pill px-3 py-1 fw-bold month-tab-btn ' + (idx === 0 ? 'btn-primary' : 'bg-white text-muted');
                btn.setAttribute('data-month', my);
                if(idx===0) { btn.style.backgroundColor = '#004e9c'; btn.style.borderColor = '#004e9c'; }
                else { btn.style.border = '1px solid #e0e0e0'; }
                
                btn.innerHTML = 'Tháng ' + m + '<br><small class="fw-normal" style="font-size:0.75rem;">' + y + '</small>';
                btn.onclick = function() {
                    document.querySelectorAll('.month-tab-btn').forEach(b => {
                        b.className = 'btn rounded-pill px-3 py-1 fw-bold month-tab-btn bg-white text-muted';
                        b.style.border = '1px solid #e0e0e0';
                        b.style.backgroundColor = ''; b.style.color = '';
                    });
                    btn.className = 'btn rounded-pill px-3 py-1 fw-bold month-tab-btn btn-primary';
                    btn.style.backgroundColor = '#004e9c'; btn.style.borderColor = '#004e9c';
                    btn.style.color = '#fff';
                    
                    // Show cards for this month
                    cards.forEach(c => {
                        if(c.getAttribute('data-month') === my) c.style.display = 'block';
                        else c.style.display = 'none';
                    });
                };
                tabContainer.appendChild(btn);
            });
            // trigger first tab as default, will be overridden if targetCard is found
            if(tabContainer.children.length > 0) tabContainer.children[0].click();
        }
        
        // 3. Select requested date or first available card by default
        const urlParams = new URLSearchParams(window.location.search);
        const targetDate = urlParams.get('date');
        let targetCard = null;
        
        if (targetDate) {
            targetCard = document.querySelector('.schedule-card[data-date="' + targetDate + '"]');
            if (targetCard && targetCard.querySelector('button[disabled]')) {
                targetCard = null; // Don't select if full
            }
        }
        
        if (!targetCard) {
            targetCard = firstAvailableCard || (cards.length > 0 ? cards[0] : null);
        }
        
        if (targetCard) {
            const cardMonth = targetCard.getAttribute('data-month');
            const tabToClick = document.querySelector('.month-tab-btn[data-month="' + cardMonth + '"]');
            if (tabToClick) tabToClick.click();
            
            const btn = targetCard.querySelector('.select-date-btn');
            if (btn) selectSchedule(targetCard.getAttribute('data-date'), btn);
        }
        
        updatePrice();
    });

    function selectSchedule(dateStr, btnElement, tourId) {
        // Reset all buttons and cards
        document.querySelectorAll('.select-date-btn').forEach(b => {
            if(!b.disabled) {
                b.className = 'btn btn-sm rounded-pill px-4 py-1 select-date-btn';
                b.textContent = 'Chọn';
                b.style.backgroundColor = '#f0f4ff';
                b.style.color = '#00a3ff';
                b.style.border = '1px solid #00a3ff';
            }
            const card = b.closest('.schedule-card');
            if(card) {
                card.classList.remove('selected');
                card.style.borderColor = '#e0e0e0';
                card.style.setProperty('border-color', '#e0e0e0', 'important');
                card.style.borderWidth = '1px';
                
                const dateDisplay = card.querySelector('.date-full-display');
                if(dateDisplay) {
                    dateDisplay.classList.remove('bg-primary', 'bg-opacity-10');
                    dateDisplay.style.color = '#333';
                }
                
                const summary = card.querySelector('.schedule-summary');
                if(summary) summary.style.setProperty('display', 'flex', 'important');
                
                const title = card.querySelector('.schedule-selected-title');
                if(title) title.style.display = 'none';
                
                const details = card.querySelector('.schedule-details');
                if(details) details.style.display = 'none';
            }
        });
        
        // Active selected button
        if(btnElement && !btnElement.disabled) {
            btnElement.className = 'btn btn-primary btn-sm rounded-pill px-4 py-1 fw-bold select-date-btn';
            btnElement.textContent = 'Đang chọn';
            btnElement.style.backgroundColor = '#00a3ff';
            btnElement.style.borderColor = '#00a3ff';
            btnElement.style.color = '#fff';
            
            const card = btnElement.closest('.schedule-card');
            if(card) {
                card.classList.add('selected');
                card.style.setProperty('border-color', '#00a3ff', 'important');
                card.style.borderWidth = '2px';
                
                const dateDisplay = card.querySelector('.date-full-display');
                if(dateDisplay) {
                    dateDisplay.classList.add('bg-primary', 'bg-opacity-10');
                    dateDisplay.style.color = '#00a3ff';
                }
                
                const summary = card.querySelector('.schedule-summary');
                if(summary) summary.style.setProperty('display', 'none', 'important');
                
                const title = card.querySelector('.schedule-selected-title');
                if(title) title.style.display = 'block';
                
                const details = card.querySelector('.schedule-details');
                if(details) details.style.display = 'block';
                
                // Update sidebar date
                const fullDisplay = card.querySelector('.date-full-display');
                if (fullDisplay && document.getElementById('displaySidebarDate')) {
                    document.getElementById('displaySidebarDate').innerHTML = fullDisplay.textContent;
                }
                
                // Update seats
                const seats = card.getAttribute('data-seats');
                if (seats && document.getElementById('displaySeats')) {
                    document.getElementById('displaySeats').textContent = seats;
                }
            }
        }
        
        // Update hidden input
        const input = document.getElementById('ngayKhoiHanhInput');
        if(input) input.value = dateStr;
        
        if (tourId) {
            const tourIdInput = document.querySelector('input[name="tourId"]');
            if (tourIdInput) {
                tourIdInput.value = tourId;
            }
        }
    }

    // Star rating for review form
    function setStar(val) {
        document.getElementById('soSaoInput').value = val;
        const stars = document.querySelectorAll('#starRating i');
        stars.forEach((s, i) => {
            s.className = i < val ? 'fa-solid fa-star fs-3' : 'fa-regular fa-star fs-3';
            s.style.color = i < val ? '#f59e0b' : '#d1d5db';
        });
    }

    // Promo + price calculation
    const giaNguoiLon = ${not empty tour.giaGiam and tour.giaGiam > 0 ? tour.giaGiam : (tour.giaTour != null ? tour.giaTour : 0)};
    const giaTreEm = ${tour.giaTreEm != null ? tour.giaTreEm : 0};
    const giaEmBe = ${tour.giaEmBe != null ? tour.giaEmBe : 0};
    // Tier Promo Info
    const tierPromoType = '${tierPromoType}';
    const tierPromoValue = parseFloat('${tierPromoValue}') || 0;
    const tierPromoMax = parseFloat('${tierPromoMax}') || 0;

    document.addEventListener("DOMContentLoaded", function() {
        updatePrice();
    });

    function formatVND(n) {
        return n.toLocaleString('vi-VN') + ' ₫';
    }

    function updateQty(id, change) {
        const input = document.getElementById(id);
        if(!input) return;
        
        if (change > 0) {
            const slNguoiLon = parseInt(document.getElementById('slNguoiLon').value || 0);
            const slTreEm = parseInt(document.getElementById('slTreEm').value || 0);
            const slEmBe = parseInt(document.getElementById('slEmBe').value || 0);
            const total = slNguoiLon + slTreEm + slEmBe;
            const soCho = parseInt('${tour.soChoConLai}');
            
            if (total >= soCho) {
                alert('Rất tiếc, tour chỉ còn ' + soCho + ' chỗ!');
                return;
            }
        }
        
        let val = parseInt(input.value) + change;
        if(val < parseInt(input.min)) val = parseInt(input.min);
        if(input.max && val > parseInt(input.max)) val = parseInt(input.max);
        input.value = val;
        
        const codeInput = document.getElementById('promoCode');
        if (codeInput && codeInput.value.trim() !== '') {
            applyPromo(true);
        } else {
            updatePrice();
        }
    }

    function updatePrice() {
        try {
            const slNguoiLon = parseInt(document.getElementById('slNguoiLon').value || 1);
            const slTreEm = parseInt(document.getElementById('slTreEm').value || 0);
            const slEmBe = parseInt(document.getElementById('slEmBe').value || 0);
            
            const totalKhach = slNguoiLon + slTreEm + slEmBe;
            
            let subtotal = (slNguoiLon * giaNguoiLon) + (slTreEm * giaTreEm) + (slEmBe * giaEmBe);
            
            let groupDiscountPercent = 0;
            if (totalKhach >= 20) groupDiscountPercent = 0.20;
            else if (totalKhach >= 10) groupDiscountPercent = 0.10;
            
            let groupDiscount = subtotal * groupDiscountPercent;
            let totalAfterGroup = subtotal - groupDiscount;
            
            const groupMsg = document.getElementById('groupDiscountMsg');
            if (groupDiscountPercent > 0) {
                groupMsg.innerHTML = '<i class="fa-solid fa-users"></i> Nhóm ' + totalKhach + ' khách: giảm ' + (groupDiscountPercent * 100) + '% (Trừ ' + formatVND(groupDiscount) + ')';
                groupMsg.classList.remove('d-none');
            } else {
                groupMsg.classList.add('d-none');
                groupMsg.innerHTML = '';
            }
            
            // Tier Discount
            let tierDiscount = 0;
            if (tierPromoType === 'PHAN_TRAM') {
                tierDiscount = totalAfterGroup * (tierPromoValue / 100);
                if (tierPromoMax > 0 && tierDiscount > tierPromoMax) {
                    tierDiscount = tierPromoMax;
                }
            } else if (tierPromoType === 'SO_TIEN') {
                tierDiscount = tierPromoValue;
            }
            
            const tierDisplay = document.getElementById('tierDiscountDisplay');
            if (tierDisplay) {
                tierDisplay.textContent = formatVND(tierDiscount);
            }
            
            let totalAfterTier = totalAfterGroup - tierDiscount;
            
            // Promo Code Discount
            const total = totalAfterTier - currentDiscount;
            
            const el = document.getElementById('totalPrice');
            if (el) el.textContent = formatVND(Math.max(0, total));
            
            const elSidebar = document.getElementById('displayPriceSidebar');
            if (elSidebar) elSidebar.textContent = formatVND(Math.max(0, total));
        } catch (e) { console.error(e); }
    }

    function applyPromo(silent = false) {
        try {
            const codeInput = document.getElementById('promoCode');
            if (!codeInput) return;
            const code = codeInput.value.trim();
            const msg = document.getElementById('promoMsg');
            
            if (!code) {
                if (msg) msg.innerHTML = '';
                currentDiscount = 0;
                const maKmInput = document.getElementById('maKhuyenMaiInput');
                const giamGiaInput = document.getElementById('giamGiaInput');
                if (maKmInput) maKmInput.value = '';
                if (giamGiaInput) giamGiaInput.value = 0;
                updatePrice();
                return;
            }
            const slNguoiLon = parseInt(document.getElementById('slNguoiLon').value || 1);
            const slTreEm = parseInt(document.getElementById('slTreEm').value || 0);
            const slEmBe = parseInt(document.getElementById('slEmBe').value || 0);
            const totalKhach = slNguoiLon + slTreEm + slEmBe;
            
            let subtotal = (slNguoiLon * giaNguoiLon) + (slTreEm * giaTreEm) + (slEmBe * giaEmBe);
            let groupDiscountPercent = 0;
            if (totalKhach >= 20) groupDiscountPercent = 0.20;
            else if (totalKhach >= 10) groupDiscountPercent = 0.10;
            
            const priceForPromo = subtotal - (subtotal * groupDiscountPercent); // Wait, should promo be applied after Tier?
            // Actually, KhuyenMaiDAO.validateCode doesn't know about Tier. ValidatePromoServlet calculates on the price given to it.
            // If BookingServlet applies Promo AFTER Tier, we must pass price AFTER Tier to validate-promo!
            let tempTier = 0;
            if (tierPromoType === 'PHAN_TRAM') {
                tempTier = priceForPromo * (tierPromoValue / 100);
                if (tierPromoMax > 0 && tempTier > tierPromoMax) tempTier = tierPromoMax;
            } else if (tierPromoType === 'SO_TIEN') {
                tempTier = tierPromoValue;
            }
            const price = priceForPromo - tempTier;
            
            // Show loading state
            if (msg && !silent) msg.innerHTML = '<span class="text-muted"><i class="fa-solid fa-spinner fa-spin"></i> Đang kiểm tra...</span>';
            
            fetch('${pageContext.request.contextPath}/validate-promo?code=' + encodeURIComponent(code) + '&price=' + price)
                .then(r => {
                    if (!r.ok) throw new Error("HTTP error " + r.status);
                    return r.json();
                })
                .then(data => {
                    if (data.valid) {
                        currentDiscount = parseFloat(data.giamGia);
                        const maKmInput = document.getElementById('maKhuyenMaiInput');
                        const giamGiaInput = document.getElementById('giamGiaInput');
                        if (maKmInput) maKmInput.value = code;
                        if (giamGiaInput) giamGiaInput.value = currentDiscount;
                        
                        if (msg) msg.innerHTML = '<span class="text-success"><i class="fa-solid fa-check-circle"></i> ' + data.tenKm + ' – Giảm ' + formatVND(currentDiscount) + '</span>';
                        updatePrice();
                    } else {
                        currentDiscount = 0;
                        const maKmInput = document.getElementById('maKhuyenMaiInput');
                        const giamGiaInput = document.getElementById('giamGiaInput');
                        if (maKmInput) maKmInput.value = '';
                        if (giamGiaInput) giamGiaInput.value = 0;
                        
                        if (msg) msg.innerHTML = '<span class="text-danger"><i class="fa-solid fa-times-circle"></i> ' + data.message + '</span>';
                        updatePrice();
                    }
                })
                .catch(err => {
                    console.error("Lỗi áp dụng mã:", err);
                    if (msg && !silent) msg.innerHTML = '<span class="text-danger"><i class="fa-solid fa-triangle-exclamation"></i> Không thể kiểm tra mã lúc này.</span>';
                });
        } catch (e) {
            console.error(e);
        }
    }
</script>
<script>
    // Gallery Logic
    let tgCurrentSlide = 0;
    const tgSlides = document.querySelectorAll('.tg-slide');
    const tgThumbs = document.querySelectorAll('.tg-thumb');
    const tgTotal = tgSlides.length;
    let autoplayInterval;

    function goToSlide(index) {
        if (tgTotal === 0) return;
        tgSlides.forEach(s => s.classList.remove('active'));
        tgThumbs.forEach(t => t.classList.remove('active'));
        
        tgSlides[index].classList.add('active');
        if (tgThumbs[index]) {
            tgThumbs[index].classList.add('active');
            // Scroll horizontally without jumping the page vertically
            const wrap = document.querySelector('.tg-thumbs-wrap');
            if (wrap) {
                const thumb = tgThumbs[index];
                const thumbCenter = thumb.offsetLeft + thumb.offsetWidth / 2;
                const wrapCenter = wrap.offsetWidth / 2;
                wrap.scrollTo({
                    left: thumbCenter - wrapCenter,
                    behavior: 'smooth'
                });
            }
        }
        
        const counter = document.getElementById('tgCurrentIdx');
        if (counter) counter.innerText = index + 1;
        
        // Pause all videos/iframes when changing slide
        document.querySelectorAll('.tg-video').forEach(v => v.pause());
        document.querySelectorAll('.tg-iframe').forEach(i => {
            const src = i.src;
            i.src = src; // Reload iframe to stop video
        });
        
        tgCurrentSlide = index;
        
        // Reset autoplay interval on interaction
        resetAutoplay();
    }

    function slideGallery(dir) {
        let newIdx = tgCurrentSlide + dir;
        if (newIdx < 0) newIdx = tgTotal - 1;
        if (newIdx >= tgTotal) newIdx = 0;
        goToSlide(newIdx);
    }
    
    function resetAutoplay() {
        if (autoplayInterval) clearInterval(autoplayInterval);
        autoplayInterval = setInterval(() => {
            // Only auto-slide if lightbox is NOT open
            if (!document.getElementById('tgLightbox').classList.contains('active')) {
                let newIdx = tgCurrentSlide + 1;
                if (newIdx >= tgTotal) newIdx = 0;
                goToSlide(newIdx);
            }
        }, 5000);
    }
    
    // Start autoplay initially
    resetAutoplay();

    // Lightbox Logic
    const tgLightbox = document.getElementById('tgLightbox');
    const tgLbImg = document.getElementById('tgLbImg');
    let lbCurrentIdx = 0;
    
    // Setup lightbox total
    const lbTotalSpan = document.getElementById('tgLbTotal');
    if (lbTotalSpan) {
        // Only count images for lightbox
        const imgSlides = Array.from(tgSlides).filter(s => s.getAttribute('data-type') === 'image');
        lbTotalSpan.innerText = imgSlides.length;
    }

    function openLightbox(index) {
        const slide = tgSlides[index];
        if (slide && slide.getAttribute('data-type') === 'image') {
            tgLbImg.src = slide.getAttribute('data-url');
            tgLightbox.classList.add('active');
            lbCurrentIdx = index;
            updateLbCounter();
        }
    }

    function closeLightbox() {
        tgLightbox.classList.remove('active');
    }

    function closeLightboxOutside(e) {
        if (e.target === tgLightbox || e.target === document.querySelector('.tg-lb-content')) {
            closeLightbox();
        }
    }

    function lbNav(dir) {
        let newIdx = lbCurrentIdx + dir;
        // Find next/prev image slide
        let found = false;
        let limit = tgTotal; // Avoid infinite loop
        while (!found && limit > 0) {
            if (newIdx < 0) newIdx = tgTotal - 1;
            if (newIdx >= tgTotal) newIdx = 0;
            if (tgSlides[newIdx].getAttribute('data-type') === 'image') {
                found = true;
            } else {
                newIdx += dir;
            }
            limit--;
        }
        if (found) {
            openLightbox(newIdx);
        }
    }

    function updateLbCounter() {
        const curSpan = document.getElementById('tgLbCur');
        if (curSpan) {
            // Calculate current index among images
            const imgSlides = Array.from(tgSlides).filter(s => s.getAttribute('data-type') === 'image');
            const curSlide = tgSlides[lbCurrentIdx];
            const realIdx = imgSlides.indexOf(curSlide) + 1;
            curSpan.innerText = realIdx;
        }
    }
    
    function scrollToModalDay(index) {
        setTimeout(() => {
            const modalBody = document.getElementById('itineraryModalBody');
            const targetElement = document.getElementById('modalDay' + index);
            if (modalBody && targetElement) {
                targetElement.scrollIntoView({ behavior: 'smooth', block: 'start' });
            }
        }, 300); // Đợi modal mở xong (300ms transition)
    }
</script>

<!-- Itinerary Modal -->
<div class="modal fade" id="itineraryModal" tabindex="-1" aria-labelledby="itineraryModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-lg">
        <div class="modal-content border-0 rounded-4 shadow">
            <div class="modal-header border-bottom bg-light rounded-top-4 py-3">
                <h5 class="modal-title fw-bold text-primary mb-0" id="itineraryModalLabel">
                    <i class="fa-solid fa-map-location-dot me-2"></i>Chi tiết lịch trình
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-0" id="itineraryModalBody" style="background-color: #f1f5f9;">
                <c:if test="${not empty itineraries}">
                    <div class="d-flex flex-column">
                        <c:forEach var="it" items="${itineraries}" varStatus="loop">
                            <div class="p-4 bg-white mb-2" id="modalDay${loop.index}">
                                <div class="d-flex align-items-center mb-3">
                                    <div class="me-3 text-primary d-flex align-items-center justify-content-center rounded-pill flex-shrink-0 fw-bold shadow-sm" style="background-color: #e0f2fe; padding: 8px 16px;">
                                        Ngày ${it.ngayThu}
                                    </div>
                                    <c:set var="cleanTitleModal" value="${it.tieuDe}" />
                                    <c:if test="${fn:contains(cleanTitleModal, ': ')}">
                                        <c:set var="cleanTitleModal" value="${fn:substringAfter(cleanTitleModal, ': ')}" />
                                    </c:if>
                                    <h5 class="fw-bold mb-0 text-dark" style="line-height: 1.4;">${cleanTitleModal}</h5>
                                </div>
                                <div class="mb-3 text-muted small fw-medium">
                                    <i class="fa-solid fa-utensils me-1 text-warning"></i> Bữa ăn: ${not empty it.buaAn ? it.buaAn : 'Theo thực tế'}
                                </div>
                                <div class="text-dark" style="font-size: 0.95rem; line-height: 1.8;">
                                    <c:if test="${not empty it.hinhAnh}">
                                        <div class="mb-4 text-center">
                                            <img src="${it.hinhAnh.startsWith('http') || it.hinhAnh.startsWith('/') ? it.hinhAnh : pageContext.request.contextPath.concat('/assets/images/').concat(it.hinhAnh)}" alt="${it.tieuDe}" class="img-fluid rounded-4 shadow-sm" style="max-height: 400px; width: 100%; object-fit: cover;">
                                        </div>
                                    </c:if>
                                    ${it.noiDung}
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:if>
            </div>
            <div class="modal-footer border-top bg-light rounded-bottom-4">
                <button type="button" class="btn btn-secondary rounded-pill px-4 fw-bold" data-bs-dismiss="modal">Đóng</button>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
