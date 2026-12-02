<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="/admin/includes/header.jsp" />

<!-- Page Header -->
<div class="page-header">
    <h1 class="page-title">
        <div class="page-title-icon"><i class="fa-solid fa-star"></i></div>
        Quản lý Đánh Giá
    </h1>
    <div class="page-actions">
        <a href="${pageContext.request.contextPath}/admin/reviews?action=export${not empty rating ? '&rating=' += rating : ''}" class="btn-admin-success">
            <i class="fa-solid fa-file-arrow-down"></i> Xuất Excel
        </a>
    </div>
</div>

<!-- Filter Panel -->
<div class="filter-panel">
    <form action="${pageContext.request.contextPath}/admin/reviews" method="get" class="row g-2 align-items-center">
        <div class="col-md-3">
            <select name="rating" class="form-select">
                <option value="">— Tất cả số sao —</option>
                <option value="5" ${rating == '5' ? 'selected' : ''}>⭐⭐⭐⭐⭐ 5 Sao</option>
                <option value="4" ${rating == '4' ? 'selected' : ''}>⭐⭐⭐⭐ 4 Sao</option>
                <option value="3" ${rating == '3' ? 'selected' : ''}>⭐⭐⭐ 3 Sao</option>
                <option value="2" ${rating == '2' ? 'selected' : ''}>⭐⭐ 2 Sao</option>
                <option value="1" ${rating == '1' ? 'selected' : ''}>⭐ 1 Sao</option>
            </select>
        </div>
        <div class="col-md-4" style="display:flex; gap:0.5rem;">
            <button type="submit" class="btn-admin-primary"><i class="fa-solid fa-filter"></i> Lọc</button>
            <a href="${pageContext.request.contextPath}/admin/reviews" class="btn-admin-outline"><i class="fa-solid fa-xmark"></i> Xóa lọc</a>
        </div>
    </form>
</div>

<!-- Data Table -->
<div class="admin-table-wrapper">
    <table class="admin-table">
        <thead>
            <tr>
                <th>Tour</th>
                <th>Khách hàng</th>
                <th>Số sao</th>
                <th style="width:35%;">Nội dung</th>
                <th>Ngày đánh giá</th>
                <th>Trạng thái</th>
                <th class="text-end" style="padding-right:1.25rem;">Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="r" items="${reviews}">
                <tr>
                    <td class="table-name">
                        <a href="${pageContext.request.contextPath}/tour-detail?id=${r.tourId}" target="_blank" style="text-decoration:none; color:var(--primary);">${r.tenTour}</a>
                    </td>
                    <td style="font-size:0.84rem;">${r.tenNguoiDung}</td>
                    <td>
                        <span style="color:#f59e0b; font-weight:700; font-size:0.9rem;">
                            ${r.soSao} <i class="fa-solid fa-star"></i>
                        </span>
                    </td>
                    <td style="font-size:0.82rem; color:var(--text-secondary);">${not empty r.nhanXet ? r.nhanXet : '<i>Không có nhận xét</i>'}</td>
                    <td style="font-size:0.82rem;"><fmt:formatDate value="${r.ngayDanhGia}" pattern="dd/MM/yyyy HH:mm" /></td>
                    <td>
                        <c:choose>
                            <c:when test="${r.trangThai == 'HIEN'}"><span class="status-badge status-badge-success"><i class="fa-solid fa-eye"></i> Hiển thị</span></c:when>
                            <c:otherwise><span class="status-badge status-badge-gray"><i class="fa-solid fa-eye-slash"></i> Đã ẩn</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-end" style="padding-right:1rem;">
                        <form action="${pageContext.request.contextPath}/admin/reviews" method="post" class="d-inline">
                            <input type="hidden" name="id" value="${r.id}">
                            <input type="hidden" name="action" value="toggle_status">
                            <button type="submit" class="btn-action ${r.trangThai == 'HIEN' ? 'btn-action-warning' : 'btn-action-success'}" title="${r.trangThai == 'HIEN' ? 'Ẩn đánh giá' : 'Hiện đánh giá'}">
                                <i class="fa-solid fa-${r.trangThai == 'HIEN' ? 'eye-slash' : 'eye'}"></i>
                                ${r.trangThai == 'HIEN' ? 'Ẩn' : 'Hiện'}
                            </button>
                        </form>
                        <form action="${pageContext.request.contextPath}/admin/reviews" method="post" class="d-inline" onsubmit="return confirm('Bạn có chắc chắn muốn xóa đánh giá này vĩnh viễn không?');">
                            <input type="hidden" name="id" value="${r.id}">
                            <input type="hidden" name="action" value="delete">
                            <button type="submit" class="btn-action btn-action-danger" title="Xóa đánh giá">
                                <i class="fa-solid fa-trash"></i>
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty reviews}">
                <tr><td colspan="7" class="table-empty"><i class="fa-solid fa-star"></i>Chưa có đánh giá nào trên hệ thống.</td></tr>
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
