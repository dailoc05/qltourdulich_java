<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="/admin/includes/header.jsp" />

<!-- Page Header -->
<div class="page-header">
    <h1 class="page-title">
        <div class="page-title-icon"><i class="fa-solid fa-clipboard-list"></i></div>
        Quản lý Đơn Đặt Tour
    </h1>
    <div class="page-actions">
        <a href="${pageContext.request.contextPath}/admin/bookings?action=export${not empty keyword ? '&keyword=' += keyword : ''}${not empty status ? '&status=' += status : ''}${not empty fromDate ? '&fromDate=' += fromDate : ''}${not empty toDate ? '&toDate=' += toDate : ''}${not empty tourId ? '&tourId=' += tourId : ''}" class="btn-admin-success">
            <i class="fa-solid fa-file-arrow-down"></i> Xuất Excel
        </a>
    </div>
</div>

<!-- Alerts -->
<c:if test="${param.msg == 'status_updated'}">
    <div class="admin-alert admin-alert-success"><i class="fa-solid fa-circle-check"></i> Cập nhật trạng thái đơn hàng thành công!</div>
</c:if>
<c:if test="${param.msg == 'error'}">
    <div class="admin-alert admin-alert-danger"><i class="fa-solid fa-circle-xmark"></i> Có lỗi xảy ra, vui lòng thử lại!</div>
</c:if>

<!-- Filter Panel -->
<div class="filter-panel">
    <form action="${pageContext.request.contextPath}/admin/bookings" method="get">
        <div class="row g-2 mb-2">
            <div class="col-md-8">
                <input type="text" name="keyword" class="form-control" placeholder="🔍  Tìm theo Mã đơn, Tên hoặc SĐT khách..." value="${keyword}">
            </div>
            <div class="col-md-4">
                <select name="status" class="form-select">
                    <option value="">— Tất cả trạng thái —</option>
                    <option value="CHO_XAC_NHAN" ${status == 'CHO_XAC_NHAN' ? 'selected' : ''}>Chờ xác nhận / Chưa thanh toán</option>
                    <option value="DA_THANH_TOAN" ${status == 'DA_THANH_TOAN' ? 'selected' : ''}>Đã thanh toán (Chờ xác nhận)</option>
                    <option value="DA_XAC_NHAN" ${status == 'DA_XAC_NHAN' ? 'selected' : ''}>Đặt tour thành công</option>
                    <option value="HOAN_THANH" ${status == 'HOAN_THANH' ? 'selected' : ''}>Hoàn thành</option>
                    <option value="DA_HUY" ${status == 'DA_HUY' ? 'selected' : ''}>Đã hủy</option>
                    <option value="CHO_HOAN_TIEN" ${status == 'CHO_HOAN_TIEN' ? 'selected' : ''}>Chờ hoàn tiền</option>
                    <option value="DA_HOAN_TIEN" ${status == 'DA_HOAN_TIEN' ? 'selected' : ''}>Đã hoàn tiền</option>
                </select>
            </div>
        </div>
        <div class="row g-2 align-items-center">
            <div class="col-md-4">
                <div class="input-group">
                    <span class="input-group-text bg-light text-muted border-end-0">Từ</span>
                    <input type="date" name="fromDate" class="form-control border-start-0" value="${fromDate}">
                </div>
            </div>
            <div class="col-md-4">
                <div class="input-group">
                    <span class="input-group-text bg-light text-muted border-end-0">Đến</span>
                    <input type="date" name="toDate" class="form-control border-start-0" value="${toDate}">
                </div>
            </div>
            <div class="col-md-4" style="display:flex; gap:0.5rem;">
                <button type="submit" class="btn-admin-primary flex-grow-1"><i class="fa-solid fa-magnifying-glass"></i> Tìm</button>
                <a href="${pageContext.request.contextPath}/admin/bookings" class="btn-admin-outline"><i class="fa-solid fa-xmark"></i> Xóa lọc</a>
            </div>
        </div>
    </form>
</div>

<!-- Data Table -->
<div class="admin-table-wrapper">
    <table class="admin-table">
        <thead>
            <tr>
                <th>Mã Đơn</th>
                <th>Khách hàng</th>
                <th>Tên Tour</th>
                <th>Khởi hành</th>
                <th>Số lượng</th>
                <th>Tổng tiền</th>
                <th>Người xử lý</th>
                <th>Trạng thái</th>
                <th class="text-end" style="padding-right:1.25rem;">Cập nhật</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="b" items="${bookings}">
                <tr>
                    <td class="table-id" style="white-space:nowrap;">${b.maDonHang}</td>
                    <td>
                        <div class="fw-bold" style="font-size:0.8rem;">${b.user.hoTen}</div>
                        <span class="table-sub"><i class="fa-solid fa-phone fa-sm"></i> ${b.user.soDienThoai}</span>
                    </td>
                    <td style="font-size:0.8rem; max-width:140px; word-wrap: break-word;">${b.tour.tenTour}</td>
                    <td style="font-size:0.8rem; white-space:nowrap;">${b.tour.ngayKhoiHanh}</td>
                    <td style="white-space:nowrap;"><span class="status-badge status-badge-primary">${b.soLuongNguoi} người</span></td>
                    <td class="table-price" style="white-space:nowrap; font-size:0.85rem;">
                        <fmt:formatNumber value="${b.tongTien}" type="currency" currencySymbol="₫" maxFractionDigits="0" />
                    </td>
                    <td style="white-space:nowrap;">
                        <c:choose>
                            <c:when test="${not empty assignableStaff}">
                                <form action="${pageContext.request.contextPath}/admin/bookings" method="post" style="display:flex; gap:0.2rem; align-items:center;">
                                    <input type="hidden" name="action" value="assign_booking">
                                    <input type="hidden" name="bookingId" value="${b.id}">
                                    <select name="assigneeId" class="form-select form-select-sm px-2" style="max-width:90px; font-size:0.75rem;" ${sessionScope.user.vaiTro == 'GIAM_DOC' ? 'disabled' : ''}>
                                        <option value="-1">Chưa giao</option>
                                        <c:forEach var="nv" items="${assignableStaff}">
                                            <option value="${nv.id}" ${b.nguoiXuLyId == nv.id ? 'selected' : ''}>${nv.hoTen}</option>
                                        </c:forEach>
                                    </select>
                                    <c:if test="${sessionScope.user.vaiTro != 'GIAM_DOC'}">
                                        <button type="submit" class="btn-action btn-action-edit" title="Phân công" style="padding:0.15rem 0.3rem;"><i class="fa-solid fa-check"></i></button>
                                    </c:if>
                                </form>
                            </c:when>
                            <c:otherwise>
                                <span style="font-size:0.85rem; color:#555;">${b.nguoiXuLyId != null ? b.nguoiXuLyId : 'Chưa giao'}</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td style="white-space:nowrap;">
                        <c:choose>
                            <c:when test="${b.trangThai == 'CHO_XAC_NHAN'}"><span class="status-badge status-badge-warning"><i class="fa-solid fa-clock"></i> Chờ TT</span></c:when>
                            <c:when test="${b.trangThai == 'DA_THANH_TOAN'}"><span class="status-badge" style="background-color: #e0f2fe; color: #0284c7;"><i class="fa-solid fa-money-check-dollar"></i> Đã TT</span></c:when>
                            <c:when test="${b.trangThai == 'DA_XAC_NHAN'}"><span class="status-badge status-badge-success"><i class="fa-solid fa-check"></i> Thành công</span></c:when>
                            <c:when test="${b.trangThai == 'HOAN_THANH'}"><span class="status-badge status-badge-primary"><i class="fa-solid fa-flag-checkered"></i> Hoàn thành</span></c:when>
                            <c:when test="${b.trangThai == 'YEU_CAU_HUY'}"><span class="status-badge status-badge-danger"><i class="fa-solid fa-xmark"></i> YC Hủy</span></c:when>
                            <c:when test="${b.trangThai == 'DA_HUY'}"><span class="status-badge status-badge-gray"><i class="fa-solid fa-ban"></i> Đã hủy</span></c:when>
                            <c:when test="${b.trangThai == 'DA_HOAN_TIEN'}"><span class="status-badge status-badge-info"><i class="fa-solid fa-money-bill-transfer"></i> Hoàn tiền</span></c:when>
                            <c:otherwise><span class="status-badge status-badge-gray">${b.trangThai}</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-end" style="padding-right:1rem; white-space:nowrap;">
                        <!-- form action/name/method kept exactly -->
                        <form action="${pageContext.request.contextPath}/admin/bookings" method="post" class="d-inline">
                            <input type="hidden" name="action" value="update_status">
                            <input type="hidden" name="bookingId" value="${b.id}">
                            <select name="status" class="form-select form-select-sm d-inline-block px-1" style="width:85px; font-size:0.75rem;" onchange="this.form.submit()" ${sessionScope.user.vaiTro == 'GIAM_DOC' ? 'disabled' : ''}>
                                <option value="CHO_XAC_NHAN" ${b.trangThai == 'CHO_XAC_NHAN' ? 'selected' : ''}>Chờ TT</option>
                                <option value="DA_THANH_TOAN" ${b.trangThai == 'DA_THANH_TOAN' ? 'selected' : ''}>Đã TT</option>
                                <option value="DA_XAC_NHAN" ${b.trangThai == 'DA_XAC_NHAN' ? 'selected' : ''}>Xác nhận</option>
                                <option value="HOAN_THANH" ${b.trangThai == 'HOAN_THANH' ? 'selected' : ''}>Hoàn thành</option>
                                <option value="DA_HUY" ${b.trangThai == 'DA_HUY' ? 'selected' : ''}>Hủy</option>
                            </select>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty bookings}">
                <tr><td colspan="8" class="table-empty"><i class="fa-solid fa-clipboard-list"></i>Không tìm thấy đơn hàng nào.</td></tr>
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
