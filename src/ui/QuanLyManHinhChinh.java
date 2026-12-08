package ui;

import bus.BaoCaoThongKeBUS;
import entity.NhanVien;
import entity.TaiKhoan;
import util.ChonNgayLichUtil;
import util.IconUtil;
import util.WebHelpUtil;

import javax.imageio.ImageIO;
import javax.swing.BorderFactory;
import javax.swing.Box;
import javax.swing.BoxLayout;
import javax.swing.Icon;
import javax.swing.ImageIcon;
import javax.swing.JButton;
import javax.swing.JComboBox;
import javax.swing.JDialog;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JPanel;
import javax.swing.JPopupMenu;
import javax.swing.JScrollPane;
import javax.swing.SwingConstants;
import javax.swing.SwingUtilities;
import javax.swing.border.EmptyBorder;
import java.awt.BasicStroke;
import java.awt.BorderLayout;
import java.awt.CardLayout;
import java.awt.Color;
import java.awt.Component;
import java.awt.Cursor;
import java.awt.Dimension;
import java.awt.FlowLayout;
import java.awt.Font;
import java.awt.Graphics;
import java.awt.Graphics2D;
import java.awt.GridBagLayout;
import java.awt.GridLayout;
import java.awt.RenderingHints;
import java.awt.event.MouseAdapter;
import java.awt.event.MouseEvent;
import java.awt.geom.Ellipse2D;
import java.awt.geom.Path2D;
import java.awt.geom.RoundRectangle2D;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import java.net.URL;
import java.text.NumberFormat;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Locale;

public class QuanLyManHinhChinh extends JFrame {
    // Mã định danh các màn hình con trong CardLayout
    public static final String MAN_DASHBOARD = "DASHBOARD";
    public static final String MAN_SAN_PHAM = "SAN_PHAM_PHU_TUNG";
    public static final String MAN_DICH_VU = "DICH_VU_KY_THUAT";
    public static final String MAN_KHUYEN_MAI = "MA_KHUYEN_MAI";
    public static final String MAN_PHUONG_TIEN = "QUAN_LY_PHUONG_TIEN";
    public static final String MAN_HOA_DON = "QUAN_LY_HOA_DON";
    public static final String MAN_KHACH_HANG = "QUAN_LY_KHACH_HANG";
    public static final String MAN_NHAN_VIEN = "QUAN_LY_NHAN_VIEN";
    public static final String MAN_BAO_CAO = "BAO_CAO_THONG_KE";

    // Bảng màu theo thiết kế mẫu
    private static final Color MAU_NEN_HEADER = Color.WHITE;
    private static final Color MAU_VIEN_DUOI_HEADER = new Color(226, 232, 240);
    private static final Color MAU_NEN_NOI_DUNG = new Color(252, 253, 255);
    private static final Color MAU_XANH_DAM = new Color(15, 41, 66);
    private static final Color MAU_CHU_MENU = new Color(30, 41, 59);
    private static final Color MAU_CHU_NHOM_MENU = new Color(148, 163, 184);
    private static final Color MAU_NEN_MENU_ACTIVE = new Color(237, 244, 255);
    private static final Color MAU_VIEN_MENU_ACTIVE = new Color(212, 228, 255);
    private static final Color MAU_NEN_MENU_HOVER = new Color(244, 247, 252);
    private static final Color MAU_CAM_CHUC_VU = new Color(234, 106, 31);
    private static final Color MAU_NEN_DANG_XUAT = new Color(255, 241, 242);
    private static final Color MAU_NEN_DANG_XUAT_HOVER = new Color(255, 228, 230);
    private static final Color MAU_VIEN_DANG_XUAT = new Color(254, 205, 211);
    private static final Color MAU_CHU_DANG_XUAT = new Color(225, 29, 72);
    private static final Color MAU_NEN_HDSD = new Color(241, 245, 249);
    private static final Color MAU_NEN_HDSD_HOVER = new Color(226, 232, 240);

    private final TaiKhoan taiKhoanDangNhap;
    private final BaoCaoThongKeBUS baoCaoThongKeBUS = new BaoCaoThongKeBUS();
    private BufferedImage logoHeader;

    private final CardLayout boCucManHinhCon = new CardLayout();
    private final JPanel vungNoiDungChinh = new JPanel(boCucManHinhCon);

    private NutDieuHuongHeader btnDashboard;
    private NutDieuHuongHeader btnHangMucCungCap;
    private NutDieuHuongHeader btnHangMucVanHanh;
    private NutDieuHuongHeader btnQuanTriCuaHang;

    private final Map<String, NutDieuHuongHeader> mapManHinhThuocNhom = new LinkedHashMap<>();
    private final List<MucMenuThaXuong> danhSachMucMenu = new ArrayList<>();
    private String maManHinhHienTai = MAN_DASHBOARD;

    private QuanLyManHinhQuanLySanPham manHinhSanPham;
    private QuanLyManHinhQuanLyDichVu manHinhDichVu;
    private QuanLyManHinhQuanLyMaKhuyenMai manHinhKhuyenMai;
    private QuanLyManHinhQuanLyPhuongTien manHinhPhuongTien;
    private QuanLyManHinhQuanLyHoaDon manHinhHoaDon;
    private QuanLyManHinhQuanLyKhachHang manHinhKhachHang;
    private QuanLyManHinhQuanLyNhanVien manHinhNhanVien;
    private QuanLyManHinhBaoCaoThongKe manHinhBaoCaoThongKe;
    private final Map<String, JLabel> dashboardKpi = new LinkedHashMap<>();
    private final Map<String, JLabel> dashboardMoTa = new LinkedHashMap<>();
    private JComboBox<String> cboKyDashboard;
    private JButton btnTuNgayDashboard;
    private JButton btnDenNgayDashboard;
    private LocalDate tuNgayDashboard = LocalDate.now();
    private LocalDate denNgayDashboard = LocalDate.now();
    private BieuDoDashboardPanel bieuDoDashboard;
    private JPanel bangCanhBaoDashboard;

    public QuanLyManHinhChinh() {
        this(null);
    }

    public QuanLyManHinhChinh(TaiKhoan taiKhoanDangNhap) {
        this.taiKhoanDangNhap = taiKhoanDangNhap;
        taiLogoThuongHieu();
        khoiTaoGiaoDien();
        chuyenManHinh(MAN_DASHBOARD);
    }

    public TaiKhoan getTaiKhoanDangNhap() {
        return taiKhoanDangNhap;
    }

    private void khoiTaoGiaoDien() {
        setTitle("Pengu Garage - Quản lý hệ thống");
        setSize(new Dimension(1366, 768));
        setMinimumSize(new Dimension(1120, 650));
        setLocationRelativeTo(null);
        setExtendedState(JFrame.MAXIMIZED_BOTH);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);

        JPanel gocPanel = new JPanel(new BorderLayout());
        gocPanel.setBackground(MAU_NEN_NOI_DUNG);

        JPanel thanhHeader = taoThanhHeader();
        khoiTaoCacManHinhConMacDinh();

        gocPanel.add(thanhHeader, BorderLayout.NORTH);
        gocPanel.add(vungNoiDungChinh, BorderLayout.CENTER);
        setContentPane(gocPanel);
        WebHelpUtil.ganPhimTatF1(this);
    }

    private JPanel taoThanhHeader() {
        JPanel header = new JPanel(new BorderLayout());
        header.setBackground(MAU_NEN_HEADER);
        header.setPreferredSize(new Dimension(0, 64));
        header.setBorder(BorderFactory.createCompoundBorder(
                BorderFactory.createMatteBorder(0, 0, 1, 0, MAU_VIEN_DUOI_HEADER),
                new EmptyBorder(0, 20, 0, 18)
        ));

        // 1. Cụm bên trái: Logo ứng dụng + Tên thương hiệu + Thanh điều hướng danh mục
        JPanel cumTraiVaMenu = new JPanel(new FlowLayout(FlowLayout.LEFT, 0, 11));
        cumTraiVaMenu.setOpaque(false);

        JPanel cumThuongHieu = taoCumThuongHieuTrai();
        cumTraiVaMenu.add(cumThuongHieu);
        cumTraiVaMenu.add(Box.createHorizontalStrut(28));

        // Nút Dashboard trực tiếp
        btnDashboard = new NutDieuHuongHeader("Dashboard", LoaiBieuTuong.DASHBOARD, false);
        btnDashboard.addActionListener(e -> chuyenManHinh(MAN_DASHBOARD));
        cumTraiVaMenu.add(btnDashboard);
        cumTraiVaMenu.add(Box.createHorizontalStrut(10));

        // Danh mục 1: Hạng mục cung cấp
        btnHangMucCungCap = new NutDieuHuongHeader("Hạng mục cung cấp", LoaiBieuTuong.CUNG_CAP, true);
        JPopupMenu popupCungCap = taoPopupDanhMuc(
                "HẠNG MỤC CUNG CẤP",
                new ThongTinMucCon(MAN_SAN_PHAM, "Sản phẩm & Phụ tùng", LoaiBieuTuong.SAN_PHAM),
                new ThongTinMucCon(MAN_DICH_VU, "Dịch vụ kỹ thuật", LoaiBieuTuong.DICH_VU),
                new ThongTinMucCon(MAN_KHUYEN_MAI, "Mã khuyến mãi", LoaiBieuTuong.KHUYEN_MAI)
        );
        ganSuKienMoMenu(btnHangMucCungCap, popupCungCap);
        cumTraiVaMenu.add(btnHangMucCungCap);
        cumTraiVaMenu.add(Box.createHorizontalStrut(10));

        // Danh mục 2: Hạng mục vận hành
        btnHangMucVanHanh = new NutDieuHuongHeader("Hạng mục vận hành", LoaiBieuTuong.PHUONG_TIEN, true);
        JPopupMenu popupVanHanh = taoPopupDanhMuc(
                "VẬN HÀNH GARA",
                new ThongTinMucCon(MAN_PHUONG_TIEN, "Quản lý phương tiện", LoaiBieuTuong.PHUONG_TIEN),
                new ThongTinMucCon(MAN_HOA_DON, "Quản lý hóa đơn", LoaiBieuTuong.HOA_DON),
                new ThongTinMucCon(MAN_KHACH_HANG, "Quản lý khách hàng", LoaiBieuTuong.KHACH_HANG)
        );
        ganSuKienMoMenu(btnHangMucVanHanh, popupVanHanh);
        cumTraiVaMenu.add(btnHangMucVanHanh);
        cumTraiVaMenu.add(Box.createHorizontalStrut(10));

        // Danh mục 3: Quản trị cửa hàng
        btnQuanTriCuaHang = new NutDieuHuongHeader("Quản trị cửa hàng", LoaiBieuTuong.QUAN_TRI, true);
        JPopupMenu popupQuanTri = taoPopupDanhMuc(
                "QUẢN TRỊ CỬA HÀNG",
                new ThongTinMucCon(MAN_NHAN_VIEN, "Quản lý nhân viên", LoaiBieuTuong.NHAN_VIEN),
                new ThongTinMucCon(MAN_BAO_CAO, "Báo cáo & Thống kê", LoaiBieuTuong.BAO_CAO)
        );
        ganSuKienMoMenu(btnQuanTriCuaHang, popupQuanTri);
        cumTraiVaMenu.add(btnQuanTriCuaHang);
        cumTraiVaMenu.add(Box.createHorizontalStrut(10));

        // Nút dấu ! (HDSD) đặt kế bên mục Quản trị cửa hàng
        NutHuongDanSuDung btnHDSD = new NutHuongDanSuDung();
        btnHDSD.addActionListener(e -> WebHelpUtil.moHuongDan(this));
        cumTraiVaMenu.add(btnHDSD);

        // Ánh xạ màn hình con về nút nhóm cha trên Header để tô sáng đúng danh mục đang mở
        mapManHinhThuocNhom.put(MAN_DASHBOARD, btnDashboard);
        mapManHinhThuocNhom.put(MAN_SAN_PHAM, btnHangMucCungCap);
        mapManHinhThuocNhom.put(MAN_DICH_VU, btnHangMucCungCap);
        mapManHinhThuocNhom.put(MAN_KHUYEN_MAI, btnHangMucCungCap);
        mapManHinhThuocNhom.put(MAN_PHUONG_TIEN, btnHangMucVanHanh);
        mapManHinhThuocNhom.put(MAN_HOA_DON, btnHangMucVanHanh);
        mapManHinhThuocNhom.put(MAN_KHACH_HANG, btnHangMucVanHanh);
        mapManHinhThuocNhom.put(MAN_NHAN_VIEN, btnQuanTriCuaHang);
        mapManHinhThuocNhom.put(MAN_BAO_CAO, btnQuanTriCuaHang);

        // 2. Cụm bên phải: Thông tin người dùng + Nút Đăng xuất
        JPanel cumPhai = taoCumNguoiDungVaCongCuPhai();

        header.add(cumTraiVaMenu, BorderLayout.WEST);
        header.add(cumPhai, BorderLayout.EAST);
        return header;
    }

    private JPanel taoCumThuongHieuTrai() {
        JPanel panel = new JPanel(new FlowLayout(FlowLayout.LEFT, 10, 0));
        panel.setOpaque(false);
        panel.setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));

        JPanel khungLogo = new JPanel() {
            @Override
            protected void paintComponent(Graphics g) {
                super.paintComponent(g);
                Graphics2D g2 = (Graphics2D) g.create();
                g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
                g2.setColor(Color.WHITE);
                g2.fill(new RoundRectangle2D.Float(0.5f, 0.5f, getWidth() - 1f, getHeight() - 1f, 10f, 10f));
                g2.setColor(new Color(226, 232, 240));
                g2.setStroke(new BasicStroke(1f));
                g2.draw(new RoundRectangle2D.Float(0.5f, 0.5f, getWidth() - 1f, getHeight() - 1f, 10f, 10f));
                if (logoHeader != null) {
                    int x = (getWidth() - logoHeader.getWidth()) / 2;
                    int y = (getHeight() - logoHeader.getHeight()) / 2;
                    g2.drawImage(logoHeader, x, y, null);
                }
                g2.dispose();
            }
        };
        khungLogo.setOpaque(false);
        khungLogo.setPreferredSize(new Dimension(40, 40));

        JLabel lblTenApp = new JLabel("PENGU GARAGE");
        lblTenApp.setFont(new Font("Segoe UI", Font.BOLD, 16));
        lblTenApp.setForeground(MAU_XANH_DAM);

        panel.add(khungLogo);
        panel.add(lblTenApp);

        MouseAdapter veDashboard = new MouseAdapter() {
            @Override
            public void mouseClicked(MouseEvent e) {
                chuyenManHinh(MAN_DASHBOARD);
            }
        };
        panel.addMouseListener(veDashboard);
        return panel;
    }

    private JPanel taoCumNguoiDungVaCongCuPhai() {
        JPanel cumPhai = new JPanel(new FlowLayout(FlowLayout.RIGHT, 12, 11));
        cumPhai.setOpaque(false);

        NhanVien nv = taiKhoanDangNhap != null ? taiKhoanDangNhap.getMaNhanVien() : null;
        String hoTen = (nv != null && nv.getHoTen() != null) ? nv.getHoTen().trim() : "";
        String chucVu = (nv != null && nv.getChucVu() != null) ? nv.getChucVu().getTenHienThi() : "";
        if (hoTen.isEmpty() && taiKhoanDangNhap != null && taiKhoanDangNhap.getTenDangNhap() != null) {
            hoTen = taiKhoanDangNhap.getTenDangNhap();
        }

        // Khối Họ tên & Vai trò của tài khoản đăng nhập
        JPanel khoiChu = new JPanel();
        khoiChu.setOpaque(false);
        khoiChu.setLayout(new BoxLayout(khoiChu, BoxLayout.Y_AXIS));

        if (!hoTen.isEmpty()) {
            JLabel lblHoTen = new JLabel(hoTen);
            lblHoTen.setFont(new Font("Segoe UI", Font.BOLD, 13));
            lblHoTen.setForeground(MAU_CHU_MENU);
            khoiChu.add(lblHoTen);
        }

        if (!chucVu.isEmpty()) {
            JLabel lblVaiTro = new JLabel(chucVu);
            lblVaiTro.setFont(new Font("Segoe UI", Font.BOLD, 11));
            lblVaiTro.setForeground(MAU_CAM_CHUC_VU);
            khoiChu.add(lblVaiTro);
        }

        // Nút Đăng xuất
        NutDangXuat btnDangXuat = new NutDangXuat("Đăng xuất");
        btnDangXuat.addActionListener(e -> xuLyDangXuat());

        if (khoiChu.getComponentCount() > 0) {
            cumPhai.add(khoiChu);
        }
        cumPhai.add(btnDangXuat);
        return cumPhai;
    }

    private JPopupMenu taoPopupDanhMuc(String tieuDeNhom, ThongTinMucCon... cacMucCon) {
        JPopupMenu popup = new JPopupMenu();
        popup.setBackground(Color.WHITE);
        popup.setBorder(BorderFactory.createCompoundBorder(
                BorderFactory.createLineBorder(new Color(220, 228, 238), 1, true),
                new EmptyBorder(8, 8, 8, 8)
        ));

        JPanel tieuDePanel = new JPanel(new BorderLayout());
        tieuDePanel.setOpaque(false);
        tieuDePanel.setBorder(new EmptyBorder(4, 12, 6, 12));
        JLabel lblNhom = new JLabel(tieuDeNhom);
        lblNhom.setFont(new Font("Segoe UI", Font.BOLD, 11));
        lblNhom.setForeground(MAU_CHU_NHOM_MENU);
        tieuDePanel.add(lblNhom, BorderLayout.WEST);
        popup.add(tieuDePanel);

        for (ThongTinMucCon muc : cacMucCon) {
            MucMenuThaXuong item = new MucMenuThaXuong(muc.maManHinh, muc.tenHienThi, muc.loaiBieuTuong);
            item.addActionListener(e -> {
                popup.setVisible(false);
                chuyenManHinh(muc.maManHinh);
            });
            danhSachMucMenu.add(item);
            popup.add(item);
        }
        return popup;
    }

    private void ganSuKienMoMenu(NutDieuHuongHeader nut, JPopupMenu popup) {
        nut.addActionListener(e -> popup.show(nut, 0, nut.getHeight() + 6));
    }

    private void khoiTaoCacManHinhConMacDinh() {
        vungNoiDungChinh.setBackground(MAU_NEN_NOI_DUNG);
        manHinhSanPham = new QuanLyManHinhQuanLySanPham();
        manHinhDichVu = new QuanLyManHinhQuanLyDichVu();
        manHinhKhuyenMai = new QuanLyManHinhQuanLyMaKhuyenMai();
        manHinhPhuongTien = new QuanLyManHinhQuanLyPhuongTien();
        manHinhHoaDon = new QuanLyManHinhQuanLyHoaDon();
        manHinhKhachHang = new QuanLyManHinhQuanLyKhachHang();
        manHinhNhanVien = new QuanLyManHinhQuanLyNhanVien();
        manHinhBaoCaoThongKe = new QuanLyManHinhBaoCaoThongKe();

        vungNoiDungChinh.add(taoManHinhDashboard(), MAN_DASHBOARD);
        vungNoiDungChinh.add(manHinhSanPham, MAN_SAN_PHAM);
        vungNoiDungChinh.add(manHinhDichVu, MAN_DICH_VU);
        vungNoiDungChinh.add(manHinhKhuyenMai, MAN_KHUYEN_MAI);
        vungNoiDungChinh.add(manHinhPhuongTien, MAN_PHUONG_TIEN);
        vungNoiDungChinh.add(manHinhHoaDon, MAN_HOA_DON);
        vungNoiDungChinh.add(manHinhKhachHang, MAN_KHACH_HANG);
        vungNoiDungChinh.add(manHinhNhanVien, MAN_NHAN_VIEN);
        vungNoiDungChinh.add(manHinhBaoCaoThongKe, MAN_BAO_CAO);
    }

    private JPanel taoManHinhTrongDashboard() {
        JPanel panel = new JPanel(new BorderLayout());
        panel.setBackground(MAU_NEN_NOI_DUNG);
        return panel;
    }

    private JPanel taoManHinhDashboard() {
        JPanel panel = new JPanel(new BorderLayout(0, 16));
        panel.setBackground(MAU_NEN_NOI_DUNG);
        panel.setBorder(new EmptyBorder(22, 26, 22, 26));

        JPanel dauTrang = new JPanel(new BorderLayout());
        dauTrang.setOpaque(false);
        JPanel cumTieuDe = new JPanel();
        cumTieuDe.setOpaque(false);
        cumTieuDe.setLayout(new BoxLayout(cumTieuDe, BoxLayout.Y_AXIS));
        JLabel lblNhom = new JLabel("TỔNG QUAN VẬN HÀNH");
        lblNhom.setFont(new Font("Segoe UI", Font.BOLD, 12));
        lblNhom.setForeground(MAU_CAM_CHUC_VU);
        JLabel lblTieuDe = new JLabel("Dashboard quản lý");
        lblTieuDe.setFont(new Font("Segoe UI", Font.BOLD, 25));
        lblTieuDe.setForeground(MAU_XANH_DAM);
        cumTieuDe.add(lblNhom);
        cumTieuDe.add(Box.createVerticalStrut(5));
        cumTieuDe.add(lblTieuDe);

        JPanel cumHanhDong = new JPanel(new FlowLayout(FlowLayout.RIGHT, 8, 0));
        cumHanhDong.setOpaque(false);
        JLabel lblKy = new JLabel("Khoảng thời gian:");
        lblKy.setFont(new Font("Segoe UI", Font.PLAIN, 13));
        lblKy.setForeground(new Color(71, 85, 105));
        cboKyDashboard = new JComboBox<>(new String[]{
                "Hôm nay", "7 ngày gần nhất", "Tháng này", "Năm nay", "Tùy chọn"
        });
        cboKyDashboard.setFont(new Font("Segoe UI", Font.PLAIN, 13));
        cboKyDashboard.setBackground(Color.WHITE);
        cboKyDashboard.addActionListener(e -> {
            if (!"Tùy chọn".equals(cboKyDashboard.getSelectedItem())) {
                capNhatKhoangNgayDashboard(LocalDate.now());
                lamMoiDashboard();
            }
        });

        btnTuNgayDashboard = taoNutNgayDashboard();
        btnDenNgayDashboard = taoNutNgayDashboard();
        btnTuNgayDashboard.addActionListener(e -> chonNgayDashboard(true));
        btnDenNgayDashboard.addActionListener(e -> chonNgayDashboard(false));
        capNhatKhoangNgayDashboard(LocalDate.now());

        JButton btnLamMoi = new JButton("Làm mới");
        btnLamMoi.setFocusPainted(false);
        btnLamMoi.addActionListener(e -> lamMoiDashboard());

        cumHanhDong.add(lblKy);
        cumHanhDong.add(cboKyDashboard);
        cumHanhDong.add(new JLabel("Từ"));
        cumHanhDong.add(btnTuNgayDashboard);
        cumHanhDong.add(new JLabel("đến"));
        cumHanhDong.add(btnDenNgayDashboard);
        cumHanhDong.add(btnLamMoi);

        dauTrang.add(cumTieuDe, BorderLayout.WEST);
        dauTrang.add(cumHanhDong, BorderLayout.EAST);

        JPanel noiDung = new JPanel();
        noiDung.setOpaque(false);
        noiDung.setLayout(new BoxLayout(noiDung, BoxLayout.Y_AXIS));
        noiDung.add(taoKpiDashboard());
        noiDung.add(Box.createVerticalStrut(16));

        JPanel hangBieuDo = new JPanel(new GridLayout(1, 2, 16, 0));
        hangBieuDo.setOpaque(false);
        bieuDoDashboard = new BieuDoDashboardPanel("Doanh thu 7 ngày gần nhất");
        bangCanhBaoDashboard = taoBangCanhBaoDashboard();
        hangBieuDo.add(bieuDoDashboard);
        hangBieuDo.add(bangCanhBaoDashboard);
        noiDung.add(hangBieuDo);

        panel.add(dauTrang, BorderLayout.NORTH);
        panel.add(new JScrollPane(noiDung), BorderLayout.CENTER);
        return panel;
    }

    private JPanel taoKpiDashboard() {
        JPanel panel = new JPanel(new GridLayout(2, 4, 12, 12));
        panel.setOpaque(false);
        taoTheKpiDashboard(panel, "Doanh thu hôm nay", "—");
        taoTheKpiDashboard(panel, "Doanh thu bán hàng", "—");
        taoTheKpiDashboard(panel, "Doanh thu dịch vụ", "—");
        taoTheKpiDashboard(panel, "Hóa đơn đã thanh toán", "—");
        taoTheKpiDashboard(panel, "Xe đang sửa chữa", "—");
        taoTheKpiDashboard(panel, "Xe chờ xử lý", "—");
        taoTheKpiDashboard(panel, "Sản phẩm sắp hết", "—");
        taoTheKpiDashboard(panel, "Tổng doanh thu tháng", "—");
        return panel;
    }

    private void taoTheKpiDashboard(JPanel khung, String tieuDe, String giaTri) {
        JPanel the = new JPanel(new BorderLayout(0, 6));
        the.setBackground(Color.WHITE);
        the.setBorder(BorderFactory.createCompoundBorder(
                BorderFactory.createLineBorder(new Color(226, 232, 240)),
                new EmptyBorder(13, 15, 13, 15)
        ));
        JLabel lblTieuDe = new JLabel(tieuDe);
        lblTieuDe.setFont(new Font("Segoe UI", Font.BOLD, 13));
        lblTieuDe.setForeground(new Color(71, 85, 105));
        JLabel lblGiaTri = new JLabel(giaTri);
        lblGiaTri.setFont(new Font("Segoe UI", Font.BOLD, 22));
        lblGiaTri.setForeground(MAU_XANH_DAM);
        JLabel lblMoTa = new JLabel("Số liệu thực tế từ hệ thống");
        lblMoTa.setFont(new Font("Segoe UI", Font.PLAIN, 11));
        lblMoTa.setForeground(new Color(100, 116, 139));
        the.add(lblTieuDe, BorderLayout.NORTH);
        the.add(lblGiaTri, BorderLayout.CENTER);
        the.add(lblMoTa, BorderLayout.SOUTH);
        dashboardKpi.put(tieuDe, lblGiaTri);
        dashboardMoTa.put(tieuDe, lblMoTa);
        khung.add(the);
    }

    private JPanel taoBangCanhBaoDashboard() {
        JPanel panel = new JPanel(new BorderLayout(0, 10));
        panel.setBackground(Color.WHITE);
        panel.setBorder(BorderFactory.createCompoundBorder(
                BorderFactory.createLineBorder(new Color(226, 232, 240)),
                new EmptyBorder(15, 16, 16, 16)
        ));
        JLabel tieuDe = new JLabel("Cảnh báo vận hành");
        tieuDe.setFont(new Font("Segoe UI", Font.BOLD, 15));
        tieuDe.setForeground(MAU_XANH_DAM);
        JPanel noiDung = new JPanel();
        noiDung.setOpaque(false);
        noiDung.setLayout(new BoxLayout(noiDung, BoxLayout.Y_AXIS));
        panel.add(tieuDe, BorderLayout.NORTH);
        panel.add(noiDung, BorderLayout.CENTER);
        return panel;
    }

    @SuppressWarnings("unchecked")
    public void lamMoiDashboard() {
        LocalDate homNay = LocalDate.now();
        String kyChon = cboKyDashboard != null
                ? String.valueOf(cboKyDashboard.getSelectedItem())
                : "Hôm nay";
        if (!"Tùy chọn".equals(kyChon)) {
            capNhatKhoangNgayDashboard(homNay);
        }
        String nhanKy = taoNhanKyThongKe(kyChon, tuNgayDashboard, denNgayDashboard);

        Map<String, Object> duLieu = baoCaoThongKeBUS.layThongKeDashboard(
                tuNgayDashboard, denNgayDashboard, homNay);
        DateTimeFormatter dinhDangNgay = DateTimeFormatter.ofPattern("dd/MM");

        capNhatTheKpi("Doanh thu hôm nay",
                dinhDangTien((Double) duLieu.get("doanhThuHomNay")),
                "Ngày " + homNay.format(dinhDangNgay));
        capNhatTheKpi("Doanh thu bán hàng",
                dinhDangTien((Double) duLieu.get("doanhThuBanHangKy")),
                nhanKy);
        capNhatTheKpi("Doanh thu dịch vụ",
                dinhDangTien((Double) duLieu.get("doanhThuDichVuKy")),
                nhanKy);
        capNhatTheKpi("Hóa đơn đã thanh toán",
                String.valueOf(duLieu.get("soHoaDonKy")),
                nhanKy);
        capNhatTheKpi("Xe đang sửa chữa",
                String.valueOf(duLieu.get("xeDangSuaChua")),
                "Hiện đang sửa tại xưởng");
        capNhatTheKpi("Xe chờ xử lý",
                String.valueOf(duLieu.get("xeChoXuLy")),
                "Đang kiểm tra / chờ duyệt giá");
        capNhatTheKpi("Sản phẩm sắp hết",
                String.valueOf(duLieu.get("sanPhamSapHet")),
                "Tồn kho <= mức tối thiểu");
        capNhatTheKpi("Tổng doanh thu tháng",
                dinhDangTien((Double) duLieu.get("tongDoanhThuThang")),
                "Tháng " + homNay.getMonthValue() + "/" + homNay.getYear());

        bieuDoDashboard.capNhat((Map<String, List<Double>>) duLieu.get("doanhThu7Ngay"), homNay);
        capNhatCanhBaoDashboard((Map<String, List<Double>>) duLieu.get("tonKhoCanhBao"));
    }

    private JButton taoNutNgayDashboard() {
        JButton btn = new JButton();
        btn.setFont(new Font("Segoe UI", Font.PLAIN, 13));
        btn.setBackground(Color.WHITE);
        btn.setFocusPainted(false);
        return btn;
    }

    private void capNhatKhoangNgayDashboard(LocalDate homNay) {
        String kyChon = cboKyDashboard != null
                ? String.valueOf(cboKyDashboard.getSelectedItem())
                : "Hôm nay";
        if ("Tùy chọn".equals(kyChon)) {
            capNhatNhanNutNgayDashboard();
            return;
        }
        denNgayDashboard = homNay;
        if ("7 ngày gần nhất".equals(kyChon)) {
            tuNgayDashboard = homNay.minusDays(6);
        } else if ("Tháng này".equals(kyChon)) {
            tuNgayDashboard = homNay.withDayOfMonth(1);
        } else if ("Năm nay".equals(kyChon)) {
            tuNgayDashboard = homNay.withDayOfYear(1);
        } else {
            tuNgayDashboard = homNay;
        }
        capNhatNhanNutNgayDashboard();
    }

    private void chonNgayDashboard(boolean laTuNgay) {
        LocalDate hienTai = laTuNgay ? tuNgayDashboard : denNgayDashboard;
        ChonNgayLichUtil.KetQuaChonNgay ketQua = ChonNgayLichUtil.hienThiLichChonNgay(
                laTuNgay ? btnTuNgayDashboard : btnDenNgayDashboard,
                laTuNgay ? "Chọn ngày bắt đầu" : "Chọn ngày kết thúc",
                hienTai,
                false);
        if (!ketQua.daXacNhan() || ketQua.ngay() == null) {
            return;
        }
        cboKyDashboard.setSelectedItem("Tùy chọn");
        if (laTuNgay) {
            tuNgayDashboard = ketQua.ngay();
            if (denNgayDashboard.isBefore(tuNgayDashboard)) {
                denNgayDashboard = tuNgayDashboard;
            }
        } else {
            denNgayDashboard = ketQua.ngay();
            if (tuNgayDashboard.isAfter(denNgayDashboard)) {
                tuNgayDashboard = denNgayDashboard;
            }
        }
        capNhatNhanNutNgayDashboard();
        lamMoiDashboard();
    }

    private void capNhatNhanNutNgayDashboard() {
        DateTimeFormatter fmt = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        if (btnTuNgayDashboard != null) {
            btnTuNgayDashboard.setText(tuNgayDashboard.format(fmt));
        }
        if (btnDenNgayDashboard != null) {
            btnDenNgayDashboard.setText(denNgayDashboard.format(fmt));
        }
    }

    private String taoNhanKyThongKe(String kyChon, LocalDate tuNgay, LocalDate denNgay) {
        DateTimeFormatter fmt = DateTimeFormatter.ofPattern("dd/MM");
        if (tuNgay.equals(denNgay)) {
            return kyChon + " (" + denNgay.format(fmt) + ")";
        }
        return kyChon + " (" + tuNgay.format(fmt) + " - " + denNgay.format(fmt) + ")";
    }

    private void capNhatTheKpi(String tieuDe, String giaTri, String moTa) {
        JLabel lblGiaTri = dashboardKpi.get(tieuDe);
        if (lblGiaTri != null) {
            lblGiaTri.setText(giaTri);
        }
        JLabel lblMoTa = dashboardMoTa.get(tieuDe);
        if (lblMoTa != null) {
            lblMoTa.setText(moTa);
        }
    }

    private void capNhatCanhBaoDashboard(Map<String, List<Double>> tonKho) {
        Component[] components = bangCanhBaoDashboard.getComponents();
        if (components.length < 2) {
            return;
        }
        JPanel noiDung = (JPanel) components[1];
        noiDung.removeAll();
        if (tonKho.isEmpty()) {
            noiDung.add(new JLabel("Không có sản phẩm dưới mức tồn tối thiểu."));
        } else {
            for (Map.Entry<String, List<Double>> item : tonKho.entrySet()) {
                List<Double> soLuong = item.getValue();
                JLabel dong = new JLabel(String.format(
                        "%s: còn %d / tối thiểu %d",
                        item.getKey(), soLuong.get(0).intValue(), soLuong.get(1).intValue()));
                dong.setBorder(new EmptyBorder(6, 0, 6, 0));
                noiDung.add(dong);
            }
        }
        noiDung.revalidate();
        noiDung.repaint();
    }

    private String dinhDangTien(double giaTri) {
        return NumberFormat.getCurrencyInstance(new Locale("vi", "VN")).format(giaTri);
    }

    private JPanel taoKhungChucNang(String tenNhom, String tenChucNang) {
        JPanel panel = new JPanel(new GridBagLayout());
        panel.setBackground(MAU_NEN_NOI_DUNG);

        JPanel the = new JPanel();
        the.setOpaque(false);
        the.setLayout(new BoxLayout(the, BoxLayout.Y_AXIS));

        JLabel lblNhom = new JLabel(tenNhom.toUpperCase(), SwingConstants.CENTER);
        lblNhom.setAlignmentX(Component.CENTER_ALIGNMENT);
        lblNhom.setFont(new Font("Segoe UI", Font.BOLD, 12));
        lblNhom.setForeground(MAU_CAM_CHUC_VU);

        JLabel lblTieuDe = new JLabel(tenChucNang, SwingConstants.CENTER);
        lblTieuDe.setAlignmentX(Component.CENTER_ALIGNMENT);
        lblTieuDe.setFont(new Font("Segoe UI", Font.BOLD, 24));
        lblTieuDe.setForeground(MAU_XANH_DAM);
        lblTieuDe.setBorder(new EmptyBorder(8, 0, 6, 0));

        JLabel lblPhu = new JLabel("Phân hệ đang sẵn sàng để tích hợp giao diện chi tiết.", SwingConstants.CENTER);
        lblPhu.setAlignmentX(Component.CENTER_ALIGNMENT);
        lblPhu.setFont(new Font("Segoe UI", Font.PLAIN, 13));
        lblPhu.setForeground(new Color(100, 116, 139));

        the.add(lblNhom);
        the.add(lblTieuDe);
        the.add(lblPhu);
        panel.add(the);
        return panel;
    }

    /**
     * Cho phép thay thế bất kỳ màn hình chức năng con nào bằng JPanel nghiệp vụ chi tiết.
     */
    public void datManHinhCon(String maManHinh, JPanel panelMoi) {
        vungNoiDungChinh.add(panelMoi, maManHinh);
        if (maManHinh.equals(maManHinhHienTai)) {
            boCucManHinhCon.show(vungNoiDungChinh, maManHinh);
        }
    }

    public void chuyenManHinh(String maManHinh) {
        this.maManHinhHienTai = maManHinh;
        if (MAN_DASHBOARD.equals(maManHinh)) {
            lamMoiDashboard();
        } else if (MAN_SAN_PHAM.equals(maManHinh) && manHinhSanPham != null) {
            manHinhSanPham.lamMoiDuLieu();
        } else if (MAN_DICH_VU.equals(maManHinh) && manHinhDichVu != null) {
            manHinhDichVu.lamMoiDuLieu();
        } else if (MAN_KHUYEN_MAI.equals(maManHinh) && manHinhKhuyenMai != null) {
            manHinhKhuyenMai.lamMoiDuLieu();
        } else if (MAN_PHUONG_TIEN.equals(maManHinh) && manHinhPhuongTien != null) {
            manHinhPhuongTien.lamMoiDuLieu();
        } else if (MAN_HOA_DON.equals(maManHinh) && manHinhHoaDon != null) {
            manHinhHoaDon.lamMoiDuLieu();
        } else if (MAN_KHACH_HANG.equals(maManHinh) && manHinhKhachHang != null) {
            manHinhKhachHang.lamMoiDuLieu();
        } else if (MAN_NHAN_VIEN.equals(maManHinh) && manHinhNhanVien != null) {
            manHinhNhanVien.lamMoiDuLieu();
        } else if (MAN_BAO_CAO.equals(maManHinh) && manHinhBaoCaoThongKe != null) {
            manHinhBaoCaoThongKe.lamMoiDuLieu();
        }
        boCucManHinhCon.show(vungNoiDungChinh, maManHinh);

        NutDieuHuongHeader nutChaActive = mapManHinhThuocNhom.get(maManHinh);
        btnDashboard.setDangChon(nutChaActive == btnDashboard);
        btnHangMucCungCap.setDangChon(nutChaActive == btnHangMucCungCap);
        btnHangMucVanHanh.setDangChon(nutChaActive == btnHangMucVanHanh);
        btnQuanTriCuaHang.setDangChon(nutChaActive == btnQuanTriCuaHang);

        for (MucMenuThaXuong item : danhSachMucMenu) {
            item.setDangChon(maManHinh.equals(item.getMaManHinh()));
        }
    }

    private void xuLyDangXuat() {
        dispose();
        new ManHinhDangNhap().setVisible(true);
    }

    private void moHopThoaiHuongDanSuDung() {
        JDialog dialog = new JDialog(this, "Hướng dẫn sử dụng (HDSD) - Phân hệ Quản lý", true);
        dialog.setSize(620, 470);
        dialog.setLocationRelativeTo(this);
        dialog.setLayout(new BorderLayout());

        JPanel dauDialog = new JPanel(new BorderLayout());
        dauDialog.setBackground(MAU_XANH_DAM);
        dauDialog.setBorder(new EmptyBorder(16, 22, 16, 22));

        JLabel lblTieuDe = new JLabel("HƯỚNG DẪN SỬ DỤNG PHÂN HỆ QUẢN LÝ");
        lblTieuDe.setFont(new Font("Segoe UI", Font.BOLD, 15));
        lblTieuDe.setForeground(Color.WHITE);
        dauDialog.add(lblTieuDe, BorderLayout.WEST);

        String noiDungHtml = """
                <html>
                <body style='font-family: Segoe UI; font-size: 11px; color: #1E293B; padding: 14px 18px; line-height: 1.55;'>
                    <p style='margin-top:0;'>Chào mừng bạn đến với <b>Pengu Garage - Service ERP</b>. Thanh điều hướng phía trên được chia thành các nhóm nghiệp vụ:</p>
                    <h4 style='color:#0F2942; margin-bottom:4px;'>1. Dashboard</h4>
                    <p style='margin-top:0;'>Theo dõi nhanh tổng quan hoạt động trong ngày, doanh thu, số lượng xe đang sửa chữa và cảnh báo tồn kho.</p>
                    <h4 style='color:#0F2942; margin-bottom:4px;'>2. Hạng mục cung cấp</h4>
                    <ul style='margin-top:2px;'>
                        <li><b>Sản phẩm &amp; Phụ tùng:</b> Quản lý danh mục phụ tùng, đơn giá bán, đơn vị tính và số lượng tồn kho.</li>
                        <li><b>Dịch vụ kỹ thuật:</b> Thiết lập bảng giá tiền công và các gói bảo dưỡng/sửa chữa tại gara.</li>
                        <li><b>Mã khuyến mãi:</b> Tạo chương trình giảm giá theo phần trăm hoặc số tiền cố định kèm hạn dùng.</li>
                    </ul>
                    <h4 style='color:#0F2942; margin-bottom:4px;'>3. Hạng mục vận hành (Vận hành gara)</h4>
                    <ul style='margin-top:2px;'>
                        <li><b>Quản lý phương tiện:</b> Tra cứu hồ sơ xe, biển số, hãng xe và lịch sử tiếp nhận bảo dưỡng.</li>
                        <li><b>Quản lý hóa đơn:</b> Kiểm tra chứng từ thanh toán dịch vụ sửa chữa và hóa đơn bán lẻ phụ tùng.</li>
                        <li><b>Quản lý khách hàng:</b> Quản lý thông tin khách hàng đăng ký và khách vãng lai.</li>
                    </ul>
                    <h4 style='color:#0F2942; margin-bottom:4px;'>4. Quản trị cửa hàng</h4>
                    <ul style='margin-top:2px;'>
                        <li><b>Quản lý nhân viên:</b> Thêm mới nhân viên (tự động cấp tài khoản đăng nhập), phân quyền và đặt lại mật khẩu.</li>
                        <li><b>Báo cáo &amp; Thống kê:</b> Thống kê doanh thu, hiệu suất kỹ thuật viên và biến động phụ tùng theo kỳ.</li>
                    </ul>
                </body>
                </html>
                """;

        JLabel lblNoiDung = new JLabel(noiDungHtml);
        lblNoiDung.setVerticalAlignment(SwingConstants.TOP);
        JScrollPane cuon = new JScrollPane(lblNoiDung);
        cuon.setBorder(null);
        cuon.getViewport().setBackground(Color.WHITE);

        JPanel chanDialog = new JPanel(new FlowLayout(FlowLayout.RIGHT, 16, 10));
        chanDialog.setBackground(new Color(248, 250, 252));
        chanDialog.setBorder(BorderFactory.createMatteBorder(1, 0, 0, 0, MAU_VIEN_DUOI_HEADER));

        JButton btnDong = new JButton("Đã hiểu");
        btnDong.setFocusPainted(false);
        btnDong.setBackground(MAU_XANH_DAM);
        btnDong.setForeground(Color.WHITE);
        btnDong.setFont(new Font("Segoe UI", Font.BOLD, 12));
        btnDong.setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));
        btnDong.setPreferredSize(new Dimension(96, 34));
        btnDong.addActionListener(e -> dialog.dispose());
        chanDialog.add(btnDong);

        dialog.add(dauDialog, BorderLayout.NORTH);
        dialog.add(cuon, BorderLayout.CENTER);
        dialog.add(chanDialog, BorderLayout.SOUTH);
        dialog.setVisible(true);
    }

    private void taiLogoThuongHieu() {
        BufferedImage goc = docAnhLogo();
        if (goc != null) {
            setIconImage(goc);
            this.logoHeader = thuNhoAnhChatLuongCao(goc, 34, 34);
        }
    }

    private BufferedImage docAnhLogo() {
        File[] cacDuongDan = new File[]{
                new File("img/logo_pengu-garage.png"),
                new File(System.getProperty("user.dir"), "img/logo_pengu-garage.png")
        };
        for (File f : cacDuongDan) {
            if (f.exists() && f.isFile()) {
                try {
                    return ImageIO.read(f);
                } catch (IOException ignored) {
                }
            }
        }
        URL url = QuanLyManHinhChinh.class.getResource("/img/logo_pengu-garage.png");
        if (url != null) {
            try {
                return ImageIO.read(url);
            } catch (IOException ignored) {
            }
        }
        return null;
    }

    private BufferedImage thuNhoAnhChatLuongCao(BufferedImage anhNguon, int rongDich, int caoDich) {
        int w = anhNguon.getWidth();
        int h = anhNguon.getHeight();
        BufferedImage hienTai = anhNguon;

        while (w > rongDich * 2 || h > caoDich * 2) {
            if (w > rongDich * 2) {
                w /= 2;
            }
            if (h > caoDich * 2) {
                h /= 2;
            }
            BufferedImage buoc = new BufferedImage(w, h, BufferedImage.TYPE_INT_ARGB);
            Graphics2D g2 = buoc.createGraphics();
            g2.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BILINEAR);
            g2.drawImage(hienTai, 0, 0, w, h, null);
            g2.dispose();
            hienTai = buoc;
        }

        BufferedImage ketQua = new BufferedImage(rongDich, caoDich, BufferedImage.TYPE_INT_ARGB);
        Graphics2D g2 = ketQua.createGraphics();
        g2.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BICUBIC);
        g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
        g2.drawImage(hienTai, 0, 0, rongDich, caoDich, null);
        g2.dispose();
        return ketQua;
    }

    private record ThongTinMucCon(String maManHinh, String tenHienThi, LoaiBieuTuong loaiBieuTuong) {
    }

    private enum LoaiBieuTuong {
        DASHBOARD,
        CUNG_CAP,
        SAN_PHAM,
        DICH_VU,
        KHUYEN_MAI,
        PHUONG_TIEN,
        HOA_DON,
        KHACH_HANG,
        QUAN_TRI,
        NHAN_VIEN,
        BAO_CAO
    }

    /**
     * Nút điều hướng trên thanh Header hỗ trợ trạng thái đang chọn (viền xanh nhạt như ảnh mẫu) và mũi tên mở rộng.
     */
    private static class NutDieuHuongHeader extends JButton {
        private final boolean coMuiTen;
        private boolean dangChon = false;
        private boolean dangTroChuot = false;

        NutDieuHuongHeader(String vanBan, LoaiBieuTuong loaiBieuTuong, boolean coMuiTen) {
            super(vanBan, new BieuTuongVector(loaiBieuTuong, 16, MAU_XANH_DAM));
            this.coMuiTen = coMuiTen;
            setFocusPainted(false);
            setBorderPainted(false);
            setContentAreaFilled(false);
            setOpaque(false);
            setFont(new Font("Segoe UI", Font.BOLD, 13));
            setForeground(MAU_CHU_MENU);
            setIconTextGap(8);
            setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));
            setBorder(new EmptyBorder(8, 14, 8, coMuiTen ? 26 : 14));

            addMouseListener(new MouseAdapter() {
                @Override
                public void mouseEntered(MouseEvent e) {
                    dangTroChuot = true;
                    repaint();
                }

                @Override
                public void mouseExited(MouseEvent e) {
                    dangTroChuot = false;
                    repaint();
                }
            });
        }

        void setDangChon(boolean dangChon) {
            this.dangChon = dangChon;
            setForeground(dangChon ? MAU_XANH_DAM : MAU_CHU_MENU);
            repaint();
        }

        @Override
        public Dimension getPreferredSize() {
            Dimension d = super.getPreferredSize();
            return new Dimension(d.width, 40);
        }

        @Override
        protected void paintComponent(Graphics g) {
            Graphics2D g2 = (Graphics2D) g.create();
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);

            int w = getWidth();
            int h = getHeight();
            RoundRectangle2D nen = new RoundRectangle2D.Float(0.5f, 0.5f, w - 1f, h - 1f, 10f, 10f);

            if (dangChon) {
                g2.setColor(MAU_NEN_MENU_ACTIVE);
                g2.fill(nen);
                g2.setColor(MAU_VIEN_MENU_ACTIVE);
                g2.setStroke(new BasicStroke(1f));
                g2.draw(nen);
            } else if (dangTroChuot) {
                g2.setColor(MAU_NEN_MENU_HOVER);
                g2.fill(nen);
            }

            super.paintComponent(g);

            if (coMuiTen) {
                float mx = w - 15f;
                float my = h / 2f - 1f;
                g2.setColor(dangChon ? MAU_XANH_DAM : new Color(100, 116, 139));
                g2.setStroke(new BasicStroke(1.6f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
                Path2D muiTen = new Path2D.Float();
                muiTen.moveTo(mx - 3.5f, my - 1.5f);
                muiTen.lineTo(mx, my + 2.2f);
                muiTen.lineTo(mx + 3.5f, my - 1.5f);
                g2.draw(muiTen);
            }

            g2.dispose();
        }
    }

    /**
     * Mục chức năng bên trong menu thả xuống (tô nền xanh đậm chữ trắng khi đang chọn hoặc xanh nhạt khi di chuột).
     */
    private static class MucMenuThaXuong extends JButton {
        private final String maManHinh;
        private final LoaiBieuTuong loaiBieuTuong;
        private boolean dangChon = false;
        private boolean dangTroChuot = false;

        MucMenuThaXuong(String maManHinh, String tenHienThi, LoaiBieuTuong loaiBieuTuong) {
            super(tenHienThi);
            this.maManHinh = maManHinh;
            this.loaiBieuTuong = loaiBieuTuong;
            setFocusPainted(false);
            setBorderPainted(false);
            setContentAreaFilled(false);
            setOpaque(false);
            setHorizontalAlignment(SwingConstants.LEFT);
            setFont(new Font("Segoe UI", Font.PLAIN, 14));
            setForeground(MAU_CHU_MENU);
            setIconTextGap(12);
            setBorder(new EmptyBorder(9, 14, 9, 18));
            setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));
            capNhatIcon();

            addMouseListener(new MouseAdapter() {
                @Override
                public void mouseEntered(MouseEvent e) {
                    dangTroChuot = true;
                    repaint();
                }

                @Override
                public void mouseExited(MouseEvent e) {
                    dangTroChuot = false;
                    repaint();
                }
            });
        }

        String getMaManHinh() {
            return maManHinh;
        }

        void setDangChon(boolean dangChon) {
            this.dangChon = dangChon;
            setFont(new Font("Segoe UI", dangChon ? Font.BOLD : Font.PLAIN, 14));
            setForeground(dangChon ? Color.WHITE : MAU_CHU_MENU);
            capNhatIcon();
            repaint();
        }

        private void capNhatIcon() {
            setIcon(new BieuTuongVector(loaiBieuTuong, 17, dangChon ? Color.WHITE : new Color(43, 62, 85)));
        }

        @Override
        public Dimension getPreferredSize() {
            Dimension d = super.getPreferredSize();
            return new Dimension(Math.max(235, d.width), 40);
        }

        @Override
        public Dimension getMaximumSize() {
            Dimension d = getPreferredSize();
            return new Dimension(Integer.MAX_VALUE, d.height);
        }

        @Override
        protected void paintComponent(Graphics g) {
            Graphics2D g2 = (Graphics2D) g.create();
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);

            RoundRectangle2D nen = new RoundRectangle2D.Float(0, 0, getWidth(), getHeight(), 9f, 9f);
            if (dangChon) {
                g2.setColor(MAU_XANH_DAM);
                g2.fill(nen);
            } else if (dangTroChuot) {
                g2.setColor(MAU_NEN_MENU_ACTIVE);
                g2.fill(nen);
            }
            g2.dispose();
            super.paintComponent(g);
        }
    }

    /**
     * Nút Đăng xuất nền hồng nhạt chữ đỏ theo đúng ảnh thiết kế mẫu.
     */
    private static class NutDangXuat extends JButton {
        private boolean dangTroChuot = false;

        NutDangXuat(String chuoi) {
            super(chuoi);
            setFocusPainted(false);
            setBorderPainted(false);
            setContentAreaFilled(false);
            setOpaque(false);
            setFont(new Font("Segoe UI", Font.BOLD, 12));
            setForeground(MAU_CHU_DANG_XUAT);
            setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));
            setBorder(new EmptyBorder(7, 14, 7, 14));

            addMouseListener(new MouseAdapter() {
                @Override
                public void mouseEntered(MouseEvent e) {
                    dangTroChuot = true;
                    repaint();
                }

                @Override
                public void mouseExited(MouseEvent e) {
                    dangTroChuot = false;
                    repaint();
                }
            });
        }

        @Override
        public Dimension getPreferredSize() {
            Dimension d = super.getPreferredSize();
            return new Dimension(d.width, 36);
        }

        @Override
        protected void paintComponent(Graphics g) {
            Graphics2D g2 = (Graphics2D) g.create();
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);

            RoundRectangle2D hinh = new RoundRectangle2D.Float(0.5f, 0.5f, getWidth() - 1f, getHeight() - 1f, 9f, 9f);
            g2.setColor(dangTroChuot ? MAU_NEN_DANG_XUAT_HOVER : MAU_NEN_DANG_XUAT);
            g2.fill(hinh);
            g2.setColor(MAU_VIEN_DANG_XUAT);
            g2.setStroke(new BasicStroke(1f));
            g2.draw(hinh);
            g2.dispose();

            super.paintComponent(g);
        }
    }

    /**
     * Nút tròn dấu chấm than (!) nằm ngoài cùng bên phải Header mở Hướng dẫn sử dụng (HDSD).
     */
    private static class NutHuongDanSuDung extends JButton {
        private boolean dangTroChuot = false;

        NutHuongDanSuDung() {
            setFocusPainted(false);
            setBorderPainted(false);
            setContentAreaFilled(false);
            setOpaque(false);
            setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));
            setToolTipText("Hướng dẫn sử dụng (HDSD)");
            setPreferredSize(new Dimension(36, 36));

            addMouseListener(new MouseAdapter() {
                @Override
                public void mouseEntered(MouseEvent e) {
                    dangTroChuot = true;
                    repaint();
                }

                @Override
                public void mouseExited(MouseEvent e) {
                    dangTroChuot = false;
                    repaint();
                }
            });
        }

        @Override
        protected void paintComponent(Graphics g) {
            Graphics2D g2 = (Graphics2D) g.create();
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);

            float s = Math.min(getWidth(), getHeight()) - 1.5f;
            Ellipse2D vongTron = new Ellipse2D.Float(0.75f, 0.75f, s, s);
            g2.setColor(dangTroChuot ? MAU_NEN_HDSD_HOVER : MAU_NEN_HDSD);
            g2.fill(vongTron);
            g2.setColor(dangTroChuot ? MAU_CAM_CHUC_VU : new Color(203, 213, 225));
            g2.setStroke(new BasicStroke(1.2f));
            g2.draw(vongTron);
            g2.dispose();

            Color mau = dangTroChuot ? MAU_CAM_CHUC_VU : MAU_XANH_DAM;
            ImageIcon icon = IconUtil.layIcon("help.png", 16, 16, mau);
            if (icon != null) {
                int x = (getWidth() - icon.getIconWidth()) / 2;
                int y = (getHeight() - icon.getIconHeight()) / 2;
                icon.paintIcon(this, g, x, y);
            }
        }
    }

    /**
     * Tải icon từ thư mục img/ theo chuẩn cho toàn bộ nút trên thanh Header và menu thả xuống.
     */
    private static class BieuTuongVector implements Icon {
        private final LoaiBieuTuong loai;
        private final int kichThuoc;
        private final Color mau;

        BieuTuongVector(LoaiBieuTuong loai, int kichThuoc, Color mau) {
            this.loai = loai;
            this.kichThuoc = kichThuoc;
            this.mau = mau;
        }

        private String layTenFileIcon(LoaiBieuTuong loai) {
            return switch (loai) {
                case DASHBOARD -> "dashboard.png";
                case CUNG_CAP, SAN_PHAM -> "part.png";
                case DICH_VU -> "service.png";
                case KHUYEN_MAI -> "voucher.png";
                case PHUONG_TIEN -> "car.png";
                case HOA_DON -> "invoice.png";
                case KHACH_HANG -> "user.png";
                case QUAN_TRI, NHAN_VIEN -> "employee.png";
                case BAO_CAO -> "chart.png";
            };
        }

        @Override
        public int getIconWidth() {
            return kichThuoc;
        }

        @Override
        public int getIconHeight() {
            return kichThuoc;
        }

        @Override
        public void paintIcon(Component c, Graphics g, int x, int y) {
            Icon iconImg = IconUtil.layIcon(layTenFileIcon(loai), kichThuoc, kichThuoc, mau);
            if (iconImg != null) {
                iconImg.paintIcon(c, g, x, y);
            }
        }
    }

    private static class BieuDoDashboardPanel extends JPanel {
        private Map<String, List<Double>> duLieu = new LinkedHashMap<>();
        private LocalDate ngayKetThuc = LocalDate.now();
        private final String tieuDe;

        BieuDoDashboardPanel(String tieuDe) {
            this.tieuDe = tieuDe;
            setBackground(Color.WHITE);
            setBorder(BorderFactory.createCompoundBorder(
                    BorderFactory.createLineBorder(new Color(226, 232, 240)),
                    new EmptyBorder(14, 16, 16, 16)
            ));
            setPreferredSize(new Dimension(0, 270));
        }

        void capNhat(Map<String, List<Double>> duLieuMoi, LocalDate ngayKetThuc) {
            duLieu = new LinkedHashMap<>(duLieuMoi);
            this.ngayKetThuc = ngayKetThuc != null ? ngayKetThuc : LocalDate.now();
            repaint();
        }

        @Override
        protected void paintComponent(Graphics graphics) {
            super.paintComponent(graphics);
            Graphics2D g = (Graphics2D) graphics.create();
            g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
            g.setColor(MAU_XANH_DAM);
            g.setFont(new Font("Segoe UI", Font.BOLD, 15));
            g.drawString(tieuDe, 16, 24);

            if (duLieu.isEmpty() || duLieu.values().iterator().next().isEmpty()) {
                g.setColor(new Color(100, 116, 139));
                g.setFont(new Font("Segoe UI", Font.PLAIN, 12));
                g.drawString("Chưa có dữ liệu.", 16, 58);
                g.dispose();
                return;
            }

            Color[] mauChuoi = {MAU_CAM_CHUC_VU, new Color(37, 99, 235)};
            veChuThich(g, mauChuoi);

            int left = 54;
            int top = 54;
            int bottom = getHeight() - 34;
            int right = getWidth() - 18;
            if (right <= left + 40 || bottom <= top + 20) {
                g.dispose();
                return;
            }

            double max = 0;
            for (List<Double> giaTri : duLieu.values()) {
                for (Double value : giaTri) {
                    if (value != null) {
                        max = Math.max(max, value);
                    }
                }
            }
            if (max <= 0) {
                max = 1;
            }

            veLuoiTrucY(g, left, top, bottom, right, max);

            int soNgay = duLieu.values().iterator().next().size();
            int soChuoi = duLieu.size();
            double chieuRongNhom = (double) (right - left) / soNgay;
            int rongCot = Math.max(8, Math.min(24, (int) ((chieuRongNhom * 0.65) / soChuoi)));
            int khoangCachCot = 3;
            int tongRongNhom = soChuoi * rongCot + (soChuoi - 1) * khoangCachCot;
            DateTimeFormatter fmtNgay = DateTimeFormatter.ofPattern("dd/MM");

            for (int i = 0; i < soNgay; i++) {
                int xNhom = left + (int) (i * chieuRongNhom + (chieuRongNhom - tongRongNhom) / 2);
                int chiSoChuoi = 0;
                for (Map.Entry<String, List<Double>> entry : duLieu.entrySet()) {
                    double giaTri = entry.getValue().get(i);
                    int chieuCao = giaTri <= 0 ? 0 : Math.max(3, (int) ((bottom - top) * giaTri / max));
                    int xCot = xNhom + chiSoChuoi * (rongCot + khoangCachCot);
                    g.setColor(mauChuoi[chiSoChuoi % mauChuoi.length]);
                    if (chieuCao > 0) {
                        g.fillRect(xCot, bottom - chieuCao, rongCot, chieuCao);
                        g.setFont(new Font("Segoe UI", Font.PLAIN, 10));
                        g.setColor(new Color(71, 85, 105));
                        String nhanGiaTri = dinhDangNganGon(giaTri);
                        int wText = g.getFontMetrics().stringWidth(nhanGiaTri);
                        g.drawString(nhanGiaTri, xCot + (rongCot - wText) / 2, bottom - chieuCao - 4);
                    }
                    chiSoChuoi++;
                }
                LocalDate ngayCot = ngayKetThuc.minusDays(soNgay - 1L - i);
                String nhanNgay = ngayCot.format(fmtNgay);
                g.setFont(new Font("Segoe UI", Font.PLAIN, 11));
                g.setColor(new Color(100, 116, 139));
                int wNgay = g.getFontMetrics().stringWidth(nhanNgay);
                g.drawString(nhanNgay, xNhom + (tongRongNhom - wNgay) / 2, bottom + 17);
            }
            g.dispose();
        }

        private void veChuThich(Graphics2D g, Color[] mauChuoi) {
            g.setFont(new Font("Segoe UI", Font.PLAIN, 11));
            int x = getWidth() - 18;
            List<String> keys = new ArrayList<>(duLieu.keySet());
            for (int i = keys.size() - 1; i >= 0; i--) {
                String ten = keys.get(i);
                int w = g.getFontMetrics().stringWidth(ten);
                x -= w;
                g.setColor(new Color(71, 85, 105));
                g.drawString(ten, x, 23);
                x -= 15;
                g.setColor(mauChuoi[i % mauChuoi.length]);
                g.fillRect(x, 14, 10, 10);
                x -= 14;
            }
        }

        private void veLuoiTrucY(Graphics2D g, int left, int top, int bottom, int right, double max) {
            g.setFont(new Font("Segoe UI", Font.PLAIN, 10));
            double[] tyLe = {0d, 0.5d, 1d};
            for (double t : tyLe) {
                int y = bottom - (int) ((bottom - top) * t);
                g.setColor(t == 0d ? new Color(203, 213, 225) : new Color(241, 245, 249));
                g.drawLine(left, y, right, y);
                String nhan = t == 0d ? "0" : dinhDangNganGon(max * t);
                g.setColor(new Color(100, 116, 139));
                int w = g.getFontMetrics().stringWidth(nhan);
                g.drawString(nhan, left - w - 6, y + 4);
            }
        }

        private String dinhDangNganGon(double giaTri) {
            if (giaTri >= 1_000_000) {
                return String.format(Locale.US, "%.1ftr", giaTri / 1_000_000d).replace(".0tr", "tr");
            }
            if (giaTri >= 1_000) {
                return Math.round(giaTri / 1_000d) + "k";
            }
            return String.valueOf(Math.round(giaTri));
        }
    }

    public static void main(String[] args) {
        SwingUtilities.invokeLater(() -> {
            QuanLyManHinhChinh frm = new QuanLyManHinhChinh();
            frm.setVisible(true);
        });
    }
}
