<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="/admin/includes/header.jsp" />

<div class="page-header">
    <h1 class="page-title">
        <div class="page-title-icon"><i class="fa-solid fa-plane"></i></div>
        <c:choose>
            <c:when test="${not empty tour}">Cập nhật Tour</c:when>
            <c:otherwise>Thêm Tour Mới</c:otherwise>
        </c:choose>
    </h1>
    <div class="page-actions">
        <a href="${pageContext.request.contextPath}/admin/tours" class="btn-admin-outline">
            <i class="fa-solid fa-arrow-left"></i> Quay lại
        </a>
    </div>
</div>

<c:if test="${not empty param.error}">
    <div class="admin-alert admin-alert-danger">
        <i class="fa-solid fa-circle-exclamation"></i> Có lỗi xảy ra, vui lòng kiểm tra lại thông tin!
    </div>
</c:if>

<div class="admin-card mb-5">
    <div class="admin-card-body">
        <form action="${pageContext.request.contextPath}/admin/tours" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="id" value="${tour.id}">
                    
                    <h5 class="fw-bold mb-4" style="color: var(--primary);"><i class="fa-solid fa-plane-circle-check me-2"></i>Thông tin cơ bản</h5>
                    
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label fw-bold">Mã Tour</label>
                            <input type="text" class="form-control" name="maTour" value="${tour.maTour}" ${not empty tour ? 'readonly' : 'required'}>
                        </div>
                        <div class="col-md-5">
                            <label class="form-label fw-bold">Tên Tour</label>
                            <input type="text" class="form-control" name="tenTour" value="${tour.tenTour}" required>
                        </div>
                        <div class="col-md-5">
                            <label class="form-label fw-bold">Điểm khởi hành</label>
                            <input type="text" class="form-control" name="diemKhoiHanh" value="${tour.diemKhoiHanh}">
                        </div>
                    </div>
                    <div class="row g-3 mt-2">
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Điểm đến</label>
                            <input type="text" class="form-control" name="diemDen" value="${tour.diemDen}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Địa điểm & Giờ tập trung</label>
                            <input type="text" class="form-control" name="diaDiemTapTrung" value="${tour.diaDiemTapTrung}" placeholder="VD: 05:00 23/10 Sân bay Tân Sơn Nhất">
                        </div>
                    </div>

                    <div class="row g-3 mt-2">
                        <div class="col-md-3">
                            <label class="form-label fw-bold">Giá Người Lớn (₫)</label>
                            <input type="number" class="form-control" name="giaTour" value="${tour.giaTour}" required>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-bold">Giá Giảm (₫)</label>
                            <input type="number" class="form-control" name="giaGiam" value="${tour.giaGiam}" placeholder="Để trống nếu không giảm">
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-bold">Giá Trẻ Em (₫)</label>
                            <input type="number" class="form-control" name="giaTreEm" value="${tour.giaTreEm}">
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-bold">Giá Em Bé (₫)</label>
                            <input type="number" class="form-control" name="giaEmBe" value="${tour.giaEmBe}">
                        </div>
                    </div>
                    
                    <div class="row g-3 mt-2">
                        <div class="col-md-2">
                            <label class="form-label fw-bold">Số ngày</label>
                            <input type="number" class="form-control" name="soNgay" value="${tour.soNgay}" required>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label fw-bold">Số đêm</label>
                            <input type="number" class="form-control" name="soDem" value="${tour.soDem}">
                        </div>
                        <div class="col-md-2">
                            <label class="form-label fw-bold">Tổng số chỗ</label>
                            <input type="number" class="form-control" name="tongSoCho" value="${tour.tongSoCho}" ${not empty tour ? 'readonly' : 'required'}>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label fw-bold">Ngày khởi hành</label>
                            <input type="date" class="form-control" name="ngayKhoiHanh" value="${tour.ngayKhoiHanh}" required>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label fw-bold">Hạn chót đặt</label>
                            <!-- Chuyển timestamp thành datetime-local -->
                            <input type="datetime-local" class="form-control" name="hanChotDatVe" value="${tour.hanChotDatVe != null ? tour.hanChotDatVe.toString().replace(' ', 'T').substring(0, 16) : ''}">
                        </div>
                        <c:if test="${not empty tour}">
                            <div class="col-md-2">
                                <label class="form-label fw-bold">Trạng thái</label>
                                <select class="form-select" name="trangThai">
                                    <option value="MO_BAN" ${tour.trangThai == 'MO_BAN' ? 'selected' : ''}>Mở bán</option>
                                    <option value="NHAP" ${tour.trangThai == 'NHAP' ? 'selected' : ''}>Bản nháp</option>
                                    <option value="DA_DONG" ${tour.trangThai == 'DA_DONG' ? 'selected' : ''}>Đã đóng</option>
                                    <option value="HOAN_THANH" ${tour.trangThai == 'HOAN_THANH' ? 'selected' : ''}>Đã hoàn thành</option>
                                </select>
                            </div>
                        </c:if>
                    </div>

                    <div class="row g-3 mt-2">
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Danh mục / Địa điểm hot</label>
                            <input type="text" class="form-control" name="loaiTour" value="${tour.loaiTour}" placeholder="VD: Phú Quốc, Đà Nẵng, Sapa...">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Phương tiện</label>
                            <input type="text" class="form-control" name="phuongTien" value="${tour.phuongTien}" placeholder="VD: Ô tô, Máy bay">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Hạng sao Khách sạn</label>
                            <select class="form-select" name="hangSaoKhachSan">
                                <option value="0" ${tour.hangSaoKhachSan == 0 ? 'selected' : ''}>Không có</option>
                                <option value="2" ${tour.hangSaoKhachSan == 2 ? 'selected' : ''}>2 Sao</option>
                                <option value="3" ${tour.hangSaoKhachSan == 3 ? 'selected' : ''}>3 Sao</option>
                                <option value="4" ${tour.hangSaoKhachSan == 4 ? 'selected' : ''}>4 Sao</option>
                                <option value="5" ${tour.hangSaoKhachSan == 5 ? 'selected' : ''}>5 Sao</option>
                            </select>
                        </div>
                    </div>

                    <div class="row g-3 mt-2">
                        <div class="col-md-8">
                            <label class="form-label fw-bold">Tên và Địa chỉ Khách sạn</label>
                            <input type="text" class="form-control" name="thongTinKhachSan" value="${tour.thongTinKhachSan}" placeholder="VD: Mường Thanh Luxury, 22 Miếu Đầm, Hà Nội">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Phụ thu phòng đơn (₫)</label>
                            <input type="number" class="form-control" name="phuThuPhongDon" value="${tour.phuThuPhongDon}">
                        </div>
                    </div>

                    <hr class="my-4 border-light">
                    <h5 class="fw-bold mb-4" style="color: var(--primary);"><i class="fa-solid fa-plane-departure me-2"></i>Lịch trình Chuyến bay (Nếu có)</h5>
                    <div class="row g-3">
                        <!-- Chuyến đi -->
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Mã chuyến ĐI (Hãng)</label>
                            <input type="text" class="form-control" name="cbDiMa" value="${tour.cbDiMa}" placeholder="VD: VN240 (Vietnam Airlines)">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Giờ bay (ĐI)</label>
                            <input type="time" class="form-control" name="cbDiGioDi" value="${tour.cbDiGioDi}">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Giờ hạ cánh (ĐI)</label>
                            <input type="time" class="form-control" name="cbDiGioDen" value="${tour.cbDiGioDen}">
                        </div>
                        
                        <!-- Chuyến về -->
                        <div class="col-md-4">
                            <label class="form-label fw-bold mt-3">Mã chuyến VỀ (Hãng)</label>
                            <input type="text" class="form-control" name="cbVeMa" value="${tour.cbVeMa}" placeholder="VD: VN231 (Vietnam Airlines)">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold mt-3">Giờ bay (VỀ)</label>
                            <input type="time" class="form-control" name="cbVeGioDi" value="${tour.cbVeGioDi}">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold mt-3">Giờ hạ cánh (VỀ)</label>
                            <input type="time" class="form-control" name="cbVeGioDen" value="${tour.cbVeGioDen}">
                        </div>
                    </div>

                    <hr class="my-4 border-light">
                    <h5 class="fw-bold mb-4" style="color: var(--primary);"><i class="fa-solid fa-images me-2"></i>Hình ảnh & Truyền thông</h5>

                    <div class="row g-4">
                        <div class="col-md-6">
                            <div class="p-3 border rounded bg-light">
                                <label class="form-label fw-bold text-dark">Ảnh đại diện (Tải lên)</label>
                                <input type="file" class="form-control mb-2" id="hinhAnhFile" name="hinhAnhFile" accept="image/*">
                                <div class="form-text small mb-1">Hoặc nhập link ảnh bên dưới.</div>
                                <input type="text" class="form-control mb-3" id="hinhAnhUrl" name="hinhAnh" value="${tour.hinhAnh}" placeholder="Link ảnh hoặc tên file (VD: phuquoc.jpg)">
                                
                                <div id="hinhAnhPreviewContainer" class="d-none">
                                    <label class="form-label small fw-bold">Xem trước:</label>
                                    <div class="border rounded bg-white p-2 position-relative d-inline-block text-center" style="min-height: 150px; display:flex; align-items:center; justify-content:center; width: 100%;">
                                        <div id="hinhAnhLoading" class="d-none spinner-border text-primary" role="status"><span class="visually-hidden">Loading...</span></div>
                                        <div id="hinhAnhWrapper" class="position-relative d-inline-block">
                                            <img id="hinhAnhPreview" src="" alt="Preview" class="img-fluid rounded" style="max-height: 200px; object-fit: contain;" onerror="this.src='https://placehold.co/400x200?text=No+Image'">
                                            <button type="button" id="btnDeleteHinhAnh" class="btn btn-sm btn-danger position-absolute top-0 end-0 rounded-circle d-none" style="transform: translate(50%, -50%); width: 24px; height: 24px; padding: 0; line-height: 1; z-index: 10;" title="Xóa ảnh">&times;</button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="p-3 border rounded bg-light">
                                <label class="form-label fw-bold text-dark">Thư viện Ảnh/Video (Tải nhiều tệp)</label>
                                <input type="file" class="form-control mb-2" id="thuVienMediaFiles" name="thuVienMediaFiles" accept="image/*,video/mp4,video/webm" multiple>
                                <div class="form-text small mb-1">Hoặc nhập link ảnh/Youtube bên dưới (cách nhau dấu phẩy).</div>
                                <input type="text" class="form-control mb-2" id="thuVienMediaUrl" name="thuVienMedia" value="${tour.thuVienMedia}" placeholder="VD: link_anh_1, link_youtube...">
                                <div class="d-flex gap-2 mb-3">
                                    <button type="button" class="btn btn-outline-danger btn-sm" onclick="thuVienMediaUrl.value=''; renderMultiplePreview();" title="Xóa toàn bộ gallery">
                                        <i class="fa-solid fa-trash me-1"></i>Xóa gallery
                                    </button>
                                </div>
                                
                                <div id="thuVienMediaPreviewContainer" class="d-none">
                                    <label class="form-label small fw-bold">Xem trước:</label>
                                    <div class="border rounded bg-white p-2 position-relative" style="min-height: 150px;">
                                        <div id="thuVienLoading" class="d-none text-center py-4"><div class="spinner-border text-primary" role="status"></div></div>
                                        <div class="d-flex flex-wrap gap-3" id="thuVienMediaPreview" style="align-content: flex-start;">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <hr class="my-4 border-light">
                    <h5 class="fw-bold mb-4" style="color: var(--primary);"><i class="fa-solid fa-file-lines me-2"></i>Mô tả & Thông tin chi tiết</h5>

                    <div class="row g-4 mb-4">
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Điểm nổi bật (Mô tả chi tiết)</label>
                            <textarea name="moTa" class="form-control bg-light border-0" rows="5" placeholder="Nhập HTML mô tả về chuyến đi...">${tour.moTa}</textarea>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Lịch trình tóm tắt</label>
                            <textarea name="lichTrinhTomTat" class="form-control bg-light border-0" rows="5" placeholder="Ngày 1: Hà Nội - Nội Bài...">${tour.lichTrinhTomTat}</textarea>
                        </div>
                    </div>
                    
                    <div class="row g-4 mb-4">
                        <div class="col-md-6">
                            <label class="form-label fw-bold text-success"><i class="fa-solid fa-circle-check me-2"></i>Dịch vụ bao gồm</label>
                            <textarea name="dichVuBaoGom" class="form-control bg-light border-0" rows="4" placeholder="Vé máy bay, Khách sạn 4 sao...">${tour.dichVuBaoGom}</textarea>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold text-danger"><i class="fa-solid fa-circle-xmark me-2"></i>Dịch vụ không bao gồm</label>
                            <textarea name="dichVuKhongBaoGom" class="form-control bg-light border-0" rows="4" placeholder="Chi phí cá nhân, VAT...">${tour.dichVuKhongBaoGom}</textarea>
                        </div>
                    </div>

                    <div class="row g-4 mb-5">
                        <div class="col-md-4">
                            <label class="form-label fw-bold text-warning text-dark"><i class="fa-solid fa-coins me-2"></i>Phụ thu</label>
                            <textarea name="phuThu" class="form-control bg-light border-0" rows="3" placeholder="Phòng đơn: 1.500.000đ, Lễ Tết: 20%...">${tour.phuThu}</textarea>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold text-info text-dark"><i class="fa-solid fa-file-contract me-2"></i>Chính sách hoàn hủy</label>
                            <textarea name="chinhSachHuy" class="form-control bg-light border-0" rows="3" placeholder="Trước 15 ngày hoàn 100%...">${tour.chinhSachHuy}</textarea>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold text-primary"><i class="fa-solid fa-child me-2"></i>Chính sách trẻ em</label>
                            <textarea name="chinhSachTreEm" class="form-control bg-light border-0" rows="3" placeholder="Dưới 2 tuổi miễn phí...">${tour.chinhSachTreEm}</textarea>
                        </div>
                    </div>

                    <hr class="my-4 border-light">

                    <h5 class="fw-bold mb-4" style="color: var(--primary);"><i class="fa-solid fa-desktop me-2"></i>Hiển thị Trang Chủ</h5>
                    <div class="row g-4 mb-5">
                        <div class="col-md-6">
                            <div class="d-flex align-items-center mb-2">
                                <div class="form-check form-switch fs-5 flex-grow-1">
                                    <input class="form-check-input" type="checkbox" id="hienThiHero" name="hienThiHero" ${tour.hienThiHero ? 'checked' : ''}>
                                    <label class="form-check-label fw-bold" for="hienThiHero">Hiển thị Slideshow lớn (Hero)</label>
                                </div>
                                <div class="d-flex align-items-center" style="width: 150px;">
                                    <label class="form-label mb-0 me-2 fw-bold text-nowrap">Thứ tự:</label>
                                    <input type="number" class="form-control form-control-sm" name="thuTuHero" value="${not empty tour ? tour.thuTuHero : 0}" min="0">
                                </div>
                            </div>
                            <small class="text-muted ms-5 d-block">Hình ảnh của tour sẽ chạy ngẫu nhiên trên cùng trang chủ. Khuyên dùng với ảnh độ phân giải cao. Thứ tự nhỏ hiển thị trước.</small>
                        </div>
                        <div class="col-md-6">
                            <div class="form-check form-switch fs-5 mb-2">
                                <input class="form-check-input" type="checkbox" id="noiBat" name="noiBat" ${tour.noiBat ? 'checked' : ''}>
                                <label class="form-check-label fw-bold" for="noiBat">Đánh dấu là "Tour Nổi Bật"</label>
                            </div>
                            <small class="text-muted ms-5 d-block">Tour sẽ xuất hiện trong danh sách 6 Tour Nổi Bật được đề xuất ở giữa trang chủ.</small>
                        </div>
                    </div>

                    <div class="d-flex justify-content-end gap-2 mt-5 pt-4 border-top">
                        <a href="${pageContext.request.contextPath}/admin/tours" class="btn-admin-outline px-4">Hủy</a>
                        <button type="submit" class="btn-admin-primary px-5 fw-bold"><i class="fa-solid fa-floppy-disk"></i> Lưu Thông Tin</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const contextPath = '${pageContext.request.contextPath}';
    
    function getImageUrl(val) {
        if (!val) return '';
        val = val.trim();
        if (val.startsWith('http')) return val;
        if (val.startsWith('/')) return val;
        return contextPath + '/assets/images/' + val;
    }

    // DOM Elements
    const hinhAnhFile = document.getElementById('hinhAnhFile');
    const hinhAnhUrl = document.getElementById('hinhAnhUrl');
    const hinhAnhPreview = document.getElementById('hinhAnhPreview');
    const hinhAnhPreviewContainer = document.getElementById('hinhAnhPreviewContainer');
    const hinhAnhLoading = document.getElementById('hinhAnhLoading');
    const hinhAnhWrapper = document.getElementById('hinhAnhWrapper');
    const btnDeleteHinhAnh = document.getElementById('btnDeleteHinhAnh');

    const thuVienMediaFiles = document.getElementById('thuVienMediaFiles');
    const thuVienMediaUrl = document.getElementById('thuVienMediaUrl');
    const thuVienMediaPreview = document.getElementById('thuVienMediaPreview');
    const thuVienMediaPreviewContainer = document.getElementById('thuVienMediaPreviewContainer');
    const thuVienLoading = document.getElementById('thuVienLoading');

    // --- 1. SINGLE IMAGE LOGIC ---
    function renderSinglePreview() {
        let val = hinhAnhUrl.value.trim();
        if (val) {
            hinhAnhPreview.src = getImageUrl(val);
            hinhAnhPreviewContainer.classList.remove('d-none');
            hinhAnhWrapper.classList.remove('d-none');
            btnDeleteHinhAnh.classList.remove('d-none');
        } else {
            hinhAnhPreviewContainer.classList.add('d-none');
        }
    }

    btnDeleteHinhAnh.addEventListener('click', function() {
        hinhAnhUrl.value = '';
        hinhAnhFile.value = '';
        renderSinglePreview();
    });

    hinhAnhUrl.addEventListener('input', renderSinglePreview);

    hinhAnhFile.addEventListener('change', function() {
        if (!this.files || this.files.length === 0) return;
        
        let formData = new FormData();
        formData.append('hinhAnhFile', this.files[0]);
        
        hinhAnhPreviewContainer.classList.remove('d-none');
        hinhAnhWrapper.classList.add('d-none');
        hinhAnhLoading.classList.remove('d-none');
        
        fetch(contextPath + '/admin/upload-media', {
            method: 'POST',
            body: formData
        })
        .then(response => response.json())
        .then(data => {
            if (data.urls && data.urls.length > 0) {
                hinhAnhUrl.value = data.urls[0];
                renderSinglePreview();
            } else if (data.error) {
                alert('Lỗi: ' + data.error);
            }
        })
        .catch(err => {
            console.error(err);
            alert('Có lỗi xảy ra khi tải ảnh lên.');
        })
        .finally(() => {
            hinhAnhLoading.classList.add('d-none');
            hinhAnhFile.value = ''; // Reset file input so user can pick the same file again if needed
        });
    });

    // --- 2. MULTIPLE MEDIA LOGIC ---
    function renderMultiplePreview() {
        thuVienMediaPreview.innerHTML = '';
        let urlString = thuVienMediaUrl.value.trim();
        
        if (!urlString) {
            thuVienMediaPreviewContainer.classList.add('d-none');
            return;
        }
        
        thuVienMediaPreviewContainer.classList.remove('d-none');
        const urls = urlString.split(',');
        
        urls.forEach((u, index) => {
            let uTrim = u.trim();
            if (uTrim) {
                // Wrapper cho mỗi ảnh
                const wrapper = document.createElement('div');
                wrapper.className = 'position-relative d-inline-block';
                
                const img = document.createElement('img');
                img.src = getImageUrl(uTrim);
                img.className = 'img-thumbnail';
                img.style = 'height: 80px; width: 80px; object-fit: cover;';
                img.onerror = function() { this.src='https://placehold.co/80x80?text=Error'; };
                
                // Nút X
                const btnDel = document.createElement('button');
                btnDel.type = 'button';
                btnDel.className = 'btn btn-sm btn-danger position-absolute top-0 end-0 rounded-circle';
                btnDel.style = 'transform: translate(30%, -30%); width: 20px; height: 20px; padding: 0; line-height: 1; font-size: 12px; z-index: 10;';
                btnDel.innerHTML = '&times;';
                btnDel.title = 'Xóa';
                
                btnDel.addEventListener('click', function() {
                    // Xóa url tại index này
                    let currentUrls = thuVienMediaUrl.value.split(',').map(s => s.trim()).filter(s => s !== '');
                    currentUrls.splice(index, 1);
                    thuVienMediaUrl.value = currentUrls.join(', ');
                    renderMultiplePreview();
                });
                
                wrapper.appendChild(img);
                wrapper.appendChild(btnDel);
                thuVienMediaPreview.appendChild(wrapper);
            }
        });
    }

    thuVienMediaUrl.addEventListener('input', renderMultiplePreview);

    thuVienMediaFiles.addEventListener('change', function() {
        if (!this.files || this.files.length === 0) return;
        
        let formData = new FormData();
        Array.from(this.files).forEach(file => {
            formData.append('file_' + file.name, file); // Dùng key động để Servlet vẫn lấy được bằng getParts()
        });
        
        thuVienMediaPreviewContainer.classList.remove('d-none');
        thuVienMediaPreview.classList.add('d-none');
        thuVienLoading.classList.remove('d-none');
        
        fetch(contextPath + '/admin/upload-media', {
            method: 'POST',
            body: formData
        })
        .then(response => response.json())
        .then(data => {
            if (data.urls && data.urls.length > 0) {
                let currentUrls = thuVienMediaUrl.value.split(',').map(s => s.trim()).filter(s => s !== '');
                // Thêm các URL mới vào
                currentUrls = currentUrls.concat(data.urls);
                thuVienMediaUrl.value = currentUrls.join(', ');
                renderMultiplePreview();
            } else if (data.error) {
                alert('Lỗi: ' + data.error);
            }
        })
        .catch(err => {
            console.error(err);
            alert('Có lỗi xảy ra khi tải thư viện lên.');
        })
        .finally(() => {
            thuVienLoading.classList.add('d-none');
            thuVienMediaPreview.classList.remove('d-none');
            thuVienMediaFiles.value = ''; // Reset
        });
    });

    // Run render on load
    window.addEventListener('DOMContentLoaded', () => {
        renderSinglePreview();
        renderMultiplePreview();
    });

    // Thêm ảnh đại diện vào gallery
    function addMainImageToGallery() {
        let mainImg = hinhAnhUrl.value.trim();
        if (!mainImg) {
            alert('Vui lòng nhập ảnh đại diện trước.');
            return;
        }
        let currentUrls = thuVienMediaUrl.value.split(',').map(s => s.trim()).filter(s => s !== '');
        if (currentUrls.includes(mainImg)) {
            alert('Ảnh đại diện đã có trong thư viện.');
            return;
        }
        currentUrls.push(mainImg);
        thuVienMediaUrl.value = currentUrls.join(', ');
        renderMultiplePreview();
    }
</script>
</body>
</html>

