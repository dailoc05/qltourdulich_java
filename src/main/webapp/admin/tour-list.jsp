<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="/admin/includes/header.jsp" />

<!-- Page Header -->
<div class="page-header">
    <h1 class="page-title">
        <div class="page-title-icon"><i class="fa-solid fa-map-location-dot"></i></div>
        Quản lý Tour
    </h1>
    <div class="page-actions">
        <a href="${pageContext.request.contextPath}/admin/tours?action=export${not empty keyword ? '&keyword=' += keyword : ''}${not empty status ? '&status=' += status : ''}${not empty fromDate ? '&fromDate=' += fromDate : ''}${not empty toDate ? '&toDate=' += toDate : ''}" class="btn-admin-success">
            <i class="fa-solid fa-file-arrow-down"></i> Xuất Excel
        </a>
        <c:if test="${sessionScope.user.vaiTro != 'GIAM_DOC'}">
            <a href="${pageContext.request.contextPath}/admin/tours?action=new" class="btn-admin-primary">
                <i class="fa-solid fa-plus"></i> Thêm Tour Mới
            </a>
        </c:if>
    </div>
</div>

<!-- Alerts -->
<c:if test="${param.msg == 'added'}">
    <div class="admin-alert admin-alert-success"><i class="fa-solid fa-circle-check"></i> Thêm Tour mới thành công!</div>
</c:if>
<c:if test="${param.msg == 'updated' || param.msg == 'success'}">
    <div class="admin-alert admin-alert-info"><i class="fa-solid fa-circle-info"></i> Cập nhật Tour thành công!</div>
</c:if>
<c:if test="${param.msg == 'cloned'}">
    <div class="admin-alert admin-alert-success"><i class="fa-solid fa-copy"></i> Nhân bản Tour thành công! Bạn có thể sửa ngày khởi hành ở bản nháp này.</div>
</c:if>
<c:if test="${param.msg == 'deleted'}">
    <div class="admin-alert admin-alert-warning"><i class="fa-solid fa-triangle-exclamation"></i> Đã chuyển Tour sang trạng thái đóng.</div>
</c:if>
<c:if test="${param.msg == 'error'}">
    <div class="admin-alert admin-alert-danger"><i class="fa-solid fa-circle-xmark"></i> Có lỗi xảy ra, vui lòng thử lại!</div>
</c:if>

<!-- Filter Panel -->
<div class="filter-panel">
    <form action="${pageContext.request.contextPath}/admin/tours" method="get">
        <div class="row g-2 mb-2">
            <div class="col-md-8">
                <input type="text" name="keyword" class="form-control" placeholder="🔍  Tìm theo Mã Tour hoặc Tên Tour..." value="${keyword}">
            </div>
            <div class="col-md-4">
                <select name="status" class="form-select">
                    <option value="">— Tất cả trạng thái —</option>
                    <option value="MO_BAN" ${status == 'MO_BAN' ? 'selected' : ''}>Đang mở bán</option>
                    <option value="NHAP" ${status == 'NHAP' ? 'selected' : ''}>Bản nháp</option>
                    <option value="DA_DONG" ${status == 'DA_DONG' ? 'selected' : ''}>Đã đóng</option>
                    <option value="HOAN_THANH" ${status == 'HOAN_THANH' ? 'selected' : ''}>Đã hoàn thành</option>
                </select>
            </div>
        </div>
        <div class="row g-2 align-items-center">
            <div class="col-md-4">
                <div class="input-group">
                    <span class="input-group-text bg-light text-muted border-end-0" title="Khởi hành từ ngày">Từ ngày</span>
                    <input type="date" name="fromDate" class="form-control border-start-0" value="${fromDate}">
                </div>
            </div>
            <div class="col-md-4">
                <div class="input-group">
                    <span class="input-group-text bg-light text-muted border-end-0" title="Khởi hành đến ngày">Đến ngày</span>
                    <input type="date" name="toDate" class="form-control border-start-0" value="${toDate}">
                </div>
            </div>
            <div class="col-md-4" style="display:flex; gap:0.5rem;">
                <button type="submit" class="btn-admin-primary flex-grow-1"><i class="fa-solid fa-magnifying-glass"></i> Tìm</button>
                <a href="${pageContext.request.contextPath}/admin/tours" class="btn-admin-outline"><i class="fa-solid fa-xmark"></i> Xóa lọc</a>
            </div>
        </div>
    </form>
</div>

<!-- Data Table -->
<div class="admin-table-wrapper">
    <table class="admin-table">
        <thead>
            <tr>
                <th>Mã Tour</th>
                <th>Tên Tour</th>
                <th>Khởi hành</th>
                <th>Giá (₫)</th>
                <th>Chỗ còn lại</th>
                <th>Trạng thái</th>
                <th class="text-end" style="padding-right:1.5rem;">Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="t" items="${tours}">
                <tr>
                    <td class="table-id">${t.maTour}</td>
                    <td class="table-name">
                        ${t.tenTour}
                        <c:if test="${t.hienThiHero}">
                            <span class="badge bg-primary ms-2" style="font-size: 0.7rem; font-weight: 500;">
                                <i class="fa-solid fa-desktop me-1"></i> Hero (${t.thuTuHero})
                            </span>
                        </c:if>
                        <c:if test="${t.noiBat}">
                            <span class="badge bg-warning text-dark ms-1" style="font-size: 0.7rem; font-weight: 500;">
                                <i class="fa-solid fa-star"></i> Nổi Bật
                            </span>
                        </c:if>
                    </td>
                    <td style="font-size:0.84rem;">${t.ngayKhoiHanh}</td>
                    <td class="table-price">
                        <fmt:formatNumber value="${t.giaTour}" type="currency" currencySymbol="" maxFractionDigits="0" />₫
                    </td>
                    <td>
                        <span class="${t.soChoConLai == 0 ? 'status-badge status-badge-danger' : 'status-badge status-badge-success'}">
                            ${t.soChoConLai}/${t.tongSoCho}
                        </span>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${t.trangThai == 'MO_BAN'}"><span class="status-badge status-badge-success"><i class="fa-solid fa-circle-dot"></i> Đang mở bán</span></c:when>
                            <c:when test="${t.trangThai == 'NHAP'}"><span class="status-badge status-badge-gray"><i class="fa-solid fa-pen"></i> Bản nháp</span></c:when>
                            <c:when test="${t.trangThai == 'DA_DONG'}"><span class="status-badge status-badge-warning"><i class="fa-solid fa-lock"></i> Đã đóng</span></c:when>
                            <c:when test="${t.trangThai == 'HOAN_THANH'}"><span class="status-badge status-badge-info"><i class="fa-solid fa-flag-checkered"></i> Hoàn thành</span></c:when>
                            <c:otherwise><span class="status-badge status-badge-gray">${t.trangThai}</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-end" style="padding-right:1rem;">
                        <div style="display:flex; gap:0.4rem; justify-content:flex-end; flex-wrap:wrap;">
                            <a href="${pageContext.request.contextPath}/admin/bookings?tourId=${t.id}" class="btn-action btn-action-success"><i class="fa-solid fa-users"></i> Khách hàng</a>
                            <a href="${pageContext.request.contextPath}/admin/itineraries?tourId=${t.id}" class="btn-action btn-action-info"><i class="fa-solid fa-route"></i> Lịch trình</a>
                            <c:set var="canEdit" value="false" />
                            <c:if test="${sessionScope.user.vaiTro == 'ADMIN' || sessionScope.user.vaiTro == 'TRUONG_PHONG'}">
                                <c:set var="canEdit" value="true" />
                            </c:if>
                            <c:if test="${sessionScope.user.vaiTro == 'NHAN_VIEN' && (t.nguoiTaoId == sessionScope.user.id)}">
                                <c:set var="canEdit" value="true" />
                            </c:if>
                            <c:if test="${canEdit}">
                                <a href="${pageContext.request.contextPath}/admin/tours?action=clone&id=${t.id}" class="btn-action btn-action-warning" title="Nhân bản Tour để tạo ngày khởi hành mới"><i class="fa-solid fa-copy"></i> Copy</a>
                                <a href="${pageContext.request.contextPath}/admin/tours?action=edit&id=${t.id}" class="btn-action btn-action-edit"><i class="fa-solid fa-pen"></i> Sửa</a>
                                <a href="${pageContext.request.contextPath}/admin/tours?action=delete&id=${t.id}" class="btn-action btn-action-danger" onclick="return confirm('Bạn có chắc muốn đóng Tour này?');"><i class="fa-solid fa-trash"></i> Xóa</a>
                            </c:if>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty tours}">
                <tr><td colspan="7" class="table-empty"><i class="fa-solid fa-map-location-dot"></i>Không tìm thấy Tour nào.</td></tr>
            </c:if>
        </tbody>
    </table>
</div>

    </div><!-- /.admin-content -->
</div><!-- /.admin-main-wrapper -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
function toggleSidebar() {
    const sidebar = document.getElementById('adminSidebar');
    const overlay = document.getElementById('sidebarOverlay');
    sidebar.classList.toggle('show');
    overlay.classList.toggle('d-none');
}
</script>
</body>
</html>
