package util;

import bus.BaoCaoThongKeBUS;
import org.apache.poi.xwpf.usermodel.ParagraphAlignment;
import org.apache.poi.xwpf.usermodel.TableRowAlign;
import org.apache.poi.xwpf.usermodel.XWPFDocument;
import org.apache.poi.xwpf.usermodel.XWPFParagraph;
import org.apache.poi.xwpf.usermodel.XWPFRun;
import org.apache.poi.xwpf.usermodel.XWPFTable;
import org.apache.poi.xwpf.usermodel.XWPFTableCell;
import org.apache.poi.xwpf.usermodel.XWPFTableRow;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.CTPageSz;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.CTSectPr;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Tiện ích xuất báo cáo thống kê ra file Microsoft Word (.docx) sử dụng Apache POI XWPF.
 */
public final class XuatBaoCaoWordUtil {
    private static final String FONT_CHUAN = "Times New Roman";
    private static final String MAU_HEADER_HEX = "0F2942";
    private static final DateTimeFormatter DINH_DANG_NGAY = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final DateTimeFormatter DINH_DANG_NGAY_GIO = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    private XuatBaoCaoWordUtil() {
    }

    /**
     * Xuất toàn bộ Báo cáo & Thống kê tổng hợp (KPI + 5 bảng chi tiết) ra file Word (.docx).
     */
    public static void xuatBaoCaoTongHop(File fileDich, LocalDate tuNgay, LocalDate denNgay, BaoCaoThongKeBUS bus)
            throws IOException {
        if (fileDich == null || bus == null) {
            throw new IllegalArgumentException("Tham số xuất báo cáo không hợp lệ");
        }
        try (XWPFDocument doc = new XWPFDocument()) {
            cauHinhTrangA4(doc);
            themPhanMoDau(doc, "BÁO CÁO & THỐNG KÊ TỔNG HỢP", tuNgay, denNgay);

            Map<String, Double> kpi = bus.layKpiDoanhThu(tuNgay, denNgay);
            int soHoaDon = bus.demHoaDonDaThanhToan(tuNgay, denNgay);
            int soPhieuSua = bus.demPhieuSua(tuNgay, denNgay);
            int tonKhoThap = bus.demTonKhoThap();

            themTieuDeMuc(doc, "I. CHỈ SỐ KPI TỔNG QUAN");
            List<Object[]> dsKpi = new ArrayList<>();
            dsKpi.add(new Object[]{"Tổng doanh thu (Bán hàng + Dịch vụ)", kpi.getOrDefault("tong", 0d)});
            dsKpi.add(new Object[]{"Doanh thu bán hàng (Phụ tùng)", kpi.getOrDefault("banHang", 0d)});
            dsKpi.add(new Object[]{"Doanh thu dịch vụ (Sửa chữa)", kpi.getOrDefault("dichVu", 0d)});
            dsKpi.add(new Object[]{"Số hóa đơn đã thanh toán", soHoaDon});
            dsKpi.add(new Object[]{"Số phiếu tiếp nhận sửa chữa", soPhieuSua});
            dsKpi.add(new Object[]{"Sản phẩm tồn kho thấp (<= mức tối thiểu)", tonKhoThap});
            themBangDuLieu(doc, new String[]{"Chỉ tiêu thống kê", "Giá trị"}, dsKpi);

            themTieuDeMuc(doc, "II. BÁO CÁO CHI TIẾT THEO PHÂN HỆ");

            themTieuDeNho(doc, "1. Báo cáo bán hàng (Phụ tùng)");
            themBangDuLieu(doc, new String[]{"Mã SP", "Tên sản phẩm", "SL bán", "Doanh thu"},
                    bus.layBaoCaoBanHang(tuNgay, denNgay));

            themTieuDeNho(doc, "2. Báo cáo dịch vụ sửa chữa");
            themBangDuLieu(doc, new String[]{"Mã DV", "Tên dịch vụ", "Số lượt", "Doanh thu"},
                    bus.layBaoCaoDichVu(tuNgay, denNgay));

            themTieuDeNho(doc, "3. Báo cáo tồn kho sản phẩm");
            themBangDuLieu(doc, new String[]{"Mã SP", "Tên sản phẩm", "Tồn kho", "Mức tối thiểu", "Giá trị tồn"},
                    bus.layBaoCaoKho());

            themTieuDeNho(doc, "4. Báo cáo hiệu suất kỹ thuật viên");
            themBangDuLieu(doc, new String[]{"Mã NV", "Họ tên", "Tổng ca", "Hoàn thành", "Tỷ lệ (%)"},
                    bus.layBaoCaoNhanVien(tuNgay, denNgay));

            themTieuDeNho(doc, "5. Báo cáo phương thức thanh toán");
            themBangDuLieu(doc, new String[]{"Phương thức", "Số hóa đơn", "Tổng tiền"},
                    bus.layBaoCaoThanhToan(tuNgay, denNgay));

            ghiFileDocx(doc, fileDich);
        }
    }

    /**
     * Xuất 1 báo cáo chi tiết bất kỳ (Bán hàng, Dịch vụ, Kho, Nhân viên, Thanh toán) ra file Word (.docx).
     */
    public static void xuatBaoCaoChiTiet(File fileDich, String tieuDe, LocalDate tuNgay, LocalDate denNgay,
                                          String[] tenCot, List<Object[]> duLieu) throws IOException {
        if (fileDich == null || tenCot == null) {
            throw new IllegalArgumentException("Tham số xuất báo cáo chi tiết không hợp lệ");
        }
        try (XWPFDocument doc = new XWPFDocument()) {
            cauHinhTrangA4(doc);
            themPhanMoDau(doc, tieuDe != null ? tieuDe.toUpperCase(Locale.ROOT) : "BÁO CÁO CHI TIẾT", tuNgay, denNgay);
            themBangDuLieu(doc, tenCot, duLieu != null ? duLieu : List.of());
            ghiFileDocx(doc, fileDich);
        }
    }

    private static void cauHinhTrangA4(XWPFDocument doc) {
        CTSectPr sectPr = doc.getDocument().getBody().addNewSectPr();
        CTPageSz pageSize = sectPr.addNewPgSz();
        pageSize.setW(BigInteger.valueOf(11906));
        pageSize.setH(BigInteger.valueOf(16838));
    }

    private static void themPhanMoDau(XWPFDocument doc, String tieuDeBaoCao, LocalDate tuNgay, LocalDate denNgay) {
        XWPFParagraph pDonVi = doc.createParagraph();
        pDonVi.setAlignment(ParagraphAlignment.CENTER);
        pDonVi.setSpacingAfter(40);
        taoRun(pDonVi, "HỆ THỐNG QUẢN LÝ GARA Ô TÔ PENGU GARAGE", true, 12, "0F2942");

        XWPFParagraph pTieuDe = doc.createParagraph();
        pTieuDe.setAlignment(ParagraphAlignment.CENTER);
        pTieuDe.setSpacingAfter(80);
        taoRun(pTieuDe, tieuDeBaoCao, true, 15, "0F2942");

        XWPFParagraph pThoiGian = doc.createParagraph();
        pThoiGian.setAlignment(ParagraphAlignment.CENTER);
        pThoiGian.setSpacingAfter(200);
        String tu = tuNgay != null ? tuNgay.format(DINH_DANG_NGAY) : "---";
        String den = denNgay != null ? denNgay.format(DINH_DANG_NGAY) : "---";
        taoRun(pThoiGian, "Kỳ báo cáo: Từ " + tu + " đến " + den
                + "   |   Ngày xuất: " + LocalDateTime.now().format(DINH_DANG_NGAY_GIO), false, 11, "475569");
    }

    private static void themTieuDeMuc(XWPFDocument doc, String text) {
        XWPFParagraph p = doc.createParagraph();
        p.setSpacingBefore(180);
        p.setSpacingAfter(80);
        taoRun(p, text, true, 12, "0F2942");
    }

    private static void themTieuDeNho(XWPFDocument doc, String text) {
        XWPFParagraph p = doc.createParagraph();
        p.setSpacingBefore(140);
        p.setSpacingAfter(60);
        taoRun(p, text, true, 11, "1E293B");
    }

    private static void themBangDuLieu(XWPFDocument doc, String[] tenCot, List<Object[]> duLieu) {
        int soDongDuLieu = Math.max(1, duLieu.size());
        XWPFTable table = doc.createTable(1 + soDongDuLieu, tenCot.length);
        table.setTableAlignment(TableRowAlign.CENTER);
        table.setWidth("100%");

        XWPFTableRow headerRow = table.getRow(0);
        for (int c = 0; c < tenCot.length; c++) {
            dinhDangO(headerRow.getCell(c), tenCot[c], true, ParagraphAlignment.CENTER, MAU_HEADER_HEX, "FFFFFF");
        }

        DecimalFormat dinhDangSo = taoDinhDangSo();
        if (duLieu.isEmpty()) {
            XWPFTableRow emptyRow = table.getRow(1);
            for (int c = 0; c < tenCot.length; c++) {
                String msg = (c == 0) ? "Không có dữ liệu trong khoảng thời gian đã chọn" : "";
                dinhDangO(emptyRow.getCell(c), msg, false, ParagraphAlignment.LEFT, null, "64748B");
            }
            return;
        }

        for (int r = 0; r < duLieu.size(); r++) {
            Object[] dong = duLieu.get(r);
            XWPFTableRow row = table.getRow(r + 1);
            String bg = (r % 2 == 1) ? "F8FAFC" : null;
            for (int c = 0; c < tenCot.length; c++) {
                Object val = (dong != null && c < dong.length) ? dong[c] : "";
                boolean laSo = val instanceof Number;
                String text = dinhDangGiaTri(val, tenCot[c], dinhDangSo);
                ParagraphAlignment align = laSo ? ParagraphAlignment.RIGHT : ParagraphAlignment.LEFT;
                dinhDangO(row.getCell(c), text, false, align, bg, "0F172A");
            }
        }
    }

    private static void dinhDangO(XWPFTableCell cell, String text, boolean dam, ParagraphAlignment align,
                                  String fillHex, String colorHex) {
        cell.setVerticalAlignment(XWPFTableCell.XWPFVertAlign.CENTER);
        if (fillHex != null) {
            cell.setColor(fillHex);
        }
        XWPFParagraph p = cell.getParagraphs().get(0);
        p.setAlignment(align);
        p.setSpacingBefore(30);
        p.setSpacingAfter(30);
        taoRun(p, text != null ? text : "", dam, 10, colorHex);
    }

    private static void taoRun(XWPFParagraph p, String text, boolean dam, int size, String colorHex) {
        XWPFRun run = p.createRun();
        run.setFontFamily(FONT_CHUAN);
        run.setFontSize(size);
        run.setBold(dam);
        if (colorHex != null) {
            run.setColor(colorHex);
        }
        run.setText(text);
    }

    private static String dinhDangGiaTri(Object val, String tenCot, DecimalFormat dinhDangSo) {
        if (val == null) {
            return "";
        }
        if (val instanceof Number num) {
            if (tenCot != null && (tenCot.contains("%") || tenCot.toLowerCase(Locale.ROOT).contains("tỷ lệ"))) {
                return String.format(Locale.US, "%.1f%%", num.doubleValue());
            }
            if (val instanceof Double || val instanceof Float) {
                return dinhDangSo.format(Math.round(num.doubleValue())) + " đ";
            }
            return dinhDangSo.format(num.longValue());
        }
        return val.toString();
    }

    private static DecimalFormat taoDinhDangSo() {
        DecimalFormatSymbols symbols = new DecimalFormatSymbols(Locale.of("vi", "VN"));
        symbols.setGroupingSeparator('.');
        return new DecimalFormat("#,##0", symbols);
    }

    private static void ghiFileDocx(XWPFDocument doc, File fileDich) throws IOException {
        File parent = fileDich.getParentFile();
        if (parent != null && !parent.exists()) {
            parent.mkdirs();
        }
        try (FileOutputStream fos = new FileOutputStream(fileDich)) {
            doc.write(fos);
        }
    }
}
