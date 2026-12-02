package com.tourbooking.model;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Timestamp;
import java.util.List;
import java.util.ArrayList;
public class Tour {
    private int id;
    private String maTour;
    private String tenTour;
    private String diemDen;
    private String moTa;
    private BigDecimal giaTour;
    private BigDecimal giaGiam;
    private int soNgay;
    private int tongSoCho;
    private int soChoConLai;
    private Date ngayKhoiHanh;
    private String hinhAnh;
    private String dichVuBaoGom;
    private String dichVuKhongBaoGom;
    private String phuThu;
    private String chinhSachHuy;
    private String thuVienMedia;
    private String trangThai;
    private Timestamp ngayTao;
    private String phuongTien;
    private int hangSaoKhachSan;
    private String loaiTour;
    private boolean hienThiHero;   // hiện trong slideshow trang chủ
    private int thuTuHero;
    private boolean noiBat;         // hiện trong phần Tour Nổi Bật
    private Integer nguoiTaoId;

    private int soDem;
    private Timestamp hanChotDatVe;
    private String chinhSachTreEm;
    private String lichTrinhTomTat;
    
    // Thuộc tính phụ trợ UI (Không phải cột DB)
    private int soChoDaDat;

    public Tour() {
    }

    public int getSoChoDaDat() { return soChoDaDat; }
    public void setSoChoDaDat(int soChoDaDat) { this.soChoDaDat = soChoDaDat; }

    public int getSoDem() { return soDem; }
    public void setSoDem(int soDem) { this.soDem = soDem; }

    public Timestamp getHanChotDatVe() { return hanChotDatVe; }
    public void setHanChotDatVe(Timestamp hanChotDatVe) { this.hanChotDatVe = hanChotDatVe; }

    public String getChinhSachTreEm() { return chinhSachTreEm; }
    public void setChinhSachTreEm(String chinhSachTreEm) { this.chinhSachTreEm = chinhSachTreEm; }

    public String getLichTrinhTomTat() { return lichTrinhTomTat; }
    public void setLichTrinhTomTat(String lichTrinhTomTat) { this.lichTrinhTomTat = lichTrinhTomTat; }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getMaTour() { return maTour; }
    public void setMaTour(String maTour) { this.maTour = maTour; }
    public String getTenTour() { return tenTour; }
    public void setTenTour(String tenTour) { this.tenTour = tenTour; }
    public String getDiemDen() { return diemDen; }
    public void setDiemDen(String diemDen) { this.diemDen = diemDen; }
    public String getMoTa() { return moTa; }
    public void setMoTa(String moTa) { this.moTa = moTa; }
    public BigDecimal getGiaTour() { return giaTour; }
    public void setGiaTour(BigDecimal giaTour) { this.giaTour = giaTour; }
    public BigDecimal getGiaGiam() { return giaGiam; }
    public void setGiaGiam(BigDecimal giaGiam) { this.giaGiam = giaGiam; }
    public int getSoNgay() { return soNgay; }
    public void setSoNgay(int soNgay) { this.soNgay = soNgay; }
    public int getTongSoCho() { return tongSoCho; }
    public void setTongSoCho(int tongSoCho) { this.tongSoCho = tongSoCho; }
    public int getSoChoConLai() { return soChoConLai; }
    public void setSoChoConLai(int soChoConLai) { this.soChoConLai = soChoConLai; }
    public Date getNgayKhoiHanh() { return ngayKhoiHanh; }
    public void setNgayKhoiHanh(Date ngayKhoiHanh) { this.ngayKhoiHanh = ngayKhoiHanh; }
    public String getHinhAnh() { return hinhAnh; }
    public void setHinhAnh(String hinhAnh) { this.hinhAnh = hinhAnh; }
    
    public String getDichVuBaoGom() { return dichVuBaoGom; }
    public void setDichVuBaoGom(String dichVuBaoGom) { this.dichVuBaoGom = dichVuBaoGom; }
    
    public String getDichVuKhongBaoGom() { return dichVuKhongBaoGom; }
    public void setDichVuKhongBaoGom(String dichVuKhongBaoGom) { this.dichVuKhongBaoGom = dichVuKhongBaoGom; }
    
    public String getPhuThu() { return phuThu; }
    public void setPhuThu(String phuThu) { this.phuThu = phuThu; }
    
    public String getChinhSachHuy() { return chinhSachHuy; }
    public void setChinhSachHuy(String chinhSachHuy) { this.chinhSachHuy = chinhSachHuy; }

    public String getThuVienMedia() { return thuVienMedia; }
    public void setThuVienMedia(String thuVienMedia) { this.thuVienMedia = thuVienMedia; }

    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }
    public Timestamp getNgayTao() { return ngayTao; }
    public void setNgayTao(Timestamp ngayTao) { this.ngayTao = ngayTao; }

    public String getPhuongTien() { return phuongTien; }
    public void setPhuongTien(String phuongTien) { this.phuongTien = phuongTien; }

    public int getHangSaoKhachSan() { return hangSaoKhachSan; }
    public void setHangSaoKhachSan(int hangSaoKhachSan) { this.hangSaoKhachSan = hangSaoKhachSan; }

    public String getLoaiTour() { return loaiTour; }
    public void setLoaiTour(String loaiTour) { this.loaiTour = loaiTour; }

    public boolean isHienThiHero() { return hienThiHero; }
    public void setHienThiHero(boolean hienThiHero) { this.hienThiHero = hienThiHero; }
    public int getThuTuHero() { return thuTuHero; }
    public void setThuTuHero(int thuTuHero) { this.thuTuHero = thuTuHero; }

    public boolean isNoiBat() { return noiBat; }
    public void setNoiBat(boolean noiBat) { this.noiBat = noiBat; }
    public Integer getNguoiTaoId() { return nguoiTaoId; }
    public void setNguoiTaoId(Integer nguoiTaoId) { this.nguoiTaoId = nguoiTaoId; }

    // --- New Fields ---
    private String diemKhoiHanh;
    private String diaDiemTapTrung;
    private String thongTinKhachSan;
    private String cbDiMa;
    private String cbDiGioDi;
    private String cbDiGioDen;
    private String cbVeMa;
    private String cbVeGioDi;
    private String cbVeGioDen;
    private BigDecimal giaTreEm;
    private BigDecimal giaEmBe;
    private BigDecimal phuThuPhongDon;
    
    private List<TourSchedule> lichKhoiHanhs = new ArrayList<>();

    public String getDiemKhoiHanh() { return diemKhoiHanh; }
    public void setDiemKhoiHanh(String diemKhoiHanh) { this.diemKhoiHanh = diemKhoiHanh; }

    public String getDiaDiemTapTrung() { return diaDiemTapTrung; }
    public void setDiaDiemTapTrung(String diaDiemTapTrung) { this.diaDiemTapTrung = diaDiemTapTrung; }

    public String getThongTinKhachSan() { return thongTinKhachSan; }
    public void setThongTinKhachSan(String thongTinKhachSan) { this.thongTinKhachSan = thongTinKhachSan; }

    public String getCbDiMa() { return cbDiMa; }
    public void setCbDiMa(String cbDiMa) { this.cbDiMa = cbDiMa; }

    public String getCbDiGioDi() { return cbDiGioDi; }
    public void setCbDiGioDi(String cbDiGioDi) { this.cbDiGioDi = cbDiGioDi; }

    public String getCbDiGioDen() { return cbDiGioDen; }
    public void setCbDiGioDen(String cbDiGioDen) { this.cbDiGioDen = cbDiGioDen; }

    public String getCbVeMa() { return cbVeMa; }
    public void setCbVeMa(String cbVeMa) { this.cbVeMa = cbVeMa; }

    public String getCbVeGioDi() { return cbVeGioDi; }
    public void setCbVeGioDi(String cbVeGioDi) { this.cbVeGioDi = cbVeGioDi; }

    public String getCbVeGioDen() { return cbVeGioDen; }
    public void setCbVeGioDen(String cbVeGioDen) { this.cbVeGioDen = cbVeGioDen; }

    public BigDecimal getGiaTreEm() { return giaTreEm; }
    public void setGiaTreEm(BigDecimal giaTreEm) { this.giaTreEm = giaTreEm; }

    public BigDecimal getGiaEmBe() { return giaEmBe; }
    public void setGiaEmBe(BigDecimal giaEmBe) { this.giaEmBe = giaEmBe; }

    public BigDecimal getPhuThuPhongDon() { return phuThuPhongDon; }
    public void setPhuThuPhongDon(BigDecimal phuThuPhongDon) { this.phuThuPhongDon = phuThuPhongDon; }

    public List<TourSchedule> getLichKhoiHanhs() { return lichKhoiHanhs; }
    public void setLichKhoiHanhs(List<TourSchedule> lichKhoiHanhs) { this.lichKhoiHanhs = lichKhoiHanhs; }
}
