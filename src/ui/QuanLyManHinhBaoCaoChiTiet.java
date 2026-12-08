package ui;

import bus.BaoCaoThongKeBUS;
import util.ChonNgayLichUtil;
import util.XuatBaoCaoWordUtil;

import javax.swing.JButton;
import javax.swing.JFileChooser;
import javax.swing.JLabel;
import javax.swing.JOptionPane;
import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.JTable;
import javax.swing.SwingConstants;
import javax.swing.border.EmptyBorder;
import javax.swing.filechooser.FileNameExtensionFilter;
import javax.swing.table.DefaultTableCellRenderer;
import javax.swing.table.DefaultTableModel;
import java.awt.BorderLayout;
import java.awt.Color;
import java.awt.Component;
import java.awt.FlowLayout;
import java.awt.Font;
import java.io.File;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Locale;

abstract class QuanLyManHinhBaoCaoChiTiet extends JPanel {
    protected static final Color MAU_NEN = new Color(248, 250, 252);
    protected static final Color MAU_XANH = new Color(15, 41, 66);
    protected final BaoCaoThongKeBUS baoCaoThongKeBUS = new BaoCaoThongKeBUS();
    private LocalDate tuNgay;
    private LocalDate denNgay;
    private final JButton btnTuNgay = new JButton();
    private final JButton btnDenNgay = new JButton();
    private final DefaultTableModel moHinhBang;
    private final String tieuDeBaoCao;
    private final String[] tenCot;

    protected QuanLyManHinhBaoCaoChiTiet(String tieuDe, String... cot) {
        this.tieuDeBaoCao = tieuDe;
        this.tenCot = cot;
        moHinhBang = new DefaultTableModel(cot, 0) {
            @Override
            public boolean isCellEditable(int row, int column) {
                return false;
            }
        };
        setLayout(new BorderLayout(0, 12));
        setBackground(MAU_NEN);
        setBorder(new EmptyBorder(18, 24, 20, 24));

        JPanel dauTrang = new JPanel(new BorderLayout());
        dauTrang.setOpaque(false);
        JLabel lblTieuDe = new JLabel(tieuDe);
        lblTieuDe.setFont(new Font("Segoe UI", Font.BOLD, 22));
        lblTieuDe.setForeground(MAU_XANH);
        dauTrang.add(lblTieuDe, BorderLayout.WEST);
        dauTrang.add(taoBoLoc(), BorderLayout.EAST);

        JTable bang = new JTable(moHinhBang);
        bang.setRowHeight(30);
        bang.setFont(new Font("Segoe UI", Font.PLAIN, 13));
        bang.getTableHeader().setFont(new Font("Segoe UI", Font.BOLD, 12));
        bang.setDefaultRenderer(Object.class, new BoVeOBaoCao());

        add(dauTrang, BorderLayout.NORTH);
        add(new JScrollPane(bang), BorderLayout.CENTER);
        datNgayMacDinh();
    }

    private JPanel taoBoLoc() {
        JPanel panel = new JPanel(new FlowLayout(FlowLayout.RIGHT, 6, 0));
        panel.setOpaque(false);
        panel.add(new JLabel("Từ"));
        panel.add(btnTuNgay);
        panel.add(new JLabel("đến"));
        panel.add(btnDenNgay);
        JButton btnLamMoi = new JButton("Làm mới");
        btnLamMoi.addActionListener(e -> lamMoiDuLieu());
        JButton btnXuatWord = new JButton("Xuất Word (.docx)");
        btnXuatWord.addActionListener(e -> xuLyXuatWord());
        panel.add(btnLamMoi);
        panel.add(btnXuatWord);
        btnTuNgay.addActionListener(e -> chonNgay(true));
        btnDenNgay.addActionListener(e -> chonNgay(false));
        return panel;
    }

    private void datNgayMacDinh() {
        LocalDate den = LocalDate.now();
        tuNgay = den.withDayOfMonth(1);
        denNgay = den;
        capNhatNutNgay();
    }

    private void chonNgay(boolean laTuNgay) {
        LocalDate hienTai = laTuNgay ? tuNgay : denNgay;
        ChonNgayLichUtil.KetQuaChonNgay ketQua = ChonNgayLichUtil.hienThiLichChonNgay(
                this, laTuNgay ? "Chọn ngày bắt đầu" : "Chọn ngày kết thúc", hienTai, false);
        if (!ketQua.daXacNhan() || ketQua.ngay() == null) {
            return;
        }
        if (laTuNgay) {
            tuNgay = ketQua.ngay();
            if (denNgay.isBefore(tuNgay)) {
                denNgay = tuNgay;
            }
        } else {
            denNgay = ketQua.ngay();
            if (tuNgay.isAfter(denNgay)) {
                tuNgay = denNgay;
            }
        }
        capNhatNutNgay();
        lamMoiDuLieu();
    }

    private void capNhatNutNgay() {
        btnTuNgay.setText(tuNgay.toString());
        btnDenNgay.setText(denNgay.toString());
    }

    protected LocalDate getTuNgay() { return tuNgay; }

    protected LocalDate getDenNgay() { return denNgay; }

    private void xuLyXuatWord() {
        JFileChooser chooser = new JFileChooser();
        chooser.setDialogTitle("Lưu báo cáo chi tiết (.docx)");
        chooser.setFileFilter(new FileNameExtensionFilter("Word Document (*.docx)", "docx"));
        String tenGoiY = (tieuDeBaoCao != null ? tieuDeBaoCao : "BaoCaoChiTiet")
                .replaceAll("[^\\p{L}\\p{N}_-]+", "_") + "_"
                + LocalDate.now().format(DateTimeFormatter.ofPattern("ddMMyyyy")) + ".docx";
        chooser.setSelectedFile(new File(tenGoiY));
        if (chooser.showSaveDialog(this) != JFileChooser.APPROVE_OPTION) {
            return;
        }
        File fileDich = chooser.getSelectedFile();
        if (!fileDich.getName().toLowerCase(Locale.ROOT).endsWith(".docx")) {
            fileDich = new File(fileDich.getParentFile(), fileDich.getName() + ".docx");
        }
        try {
            XuatBaoCaoWordUtil.xuatBaoCaoChiTiet(
                    fileDich, tieuDeBaoCao, getTuNgay(), getDenNgay(),
                    tenCot, layDuLieu(getTuNgay(), getDenNgay()));
            JOptionPane.showMessageDialog(this,
                    "Xuất báo cáo Word thành công tại:\n" + fileDich.getAbsolutePath(),
                    "Thành công", JOptionPane.INFORMATION_MESSAGE);
        } catch (Exception ex) {
            JOptionPane.showMessageDialog(this,
                    "Không thể xuất báo cáo Word: " + ex.getMessage(),
                    "Lỗi xuất file", JOptionPane.ERROR_MESSAGE);
        }
    }

    protected void lamMoiDuLieu() {
        moHinhBang.setRowCount(0);
        for (Object[] dong : layDuLieu(getTuNgay(), getDenNgay())) {
            moHinhBang.addRow(dong);
        }
    }

    protected abstract List<Object[]> layDuLieu(LocalDate tuNgay, LocalDate denNgay);

    private static class BoVeOBaoCao extends DefaultTableCellRenderer {
        private final DecimalFormat dinhDangSo;

        BoVeOBaoCao() {
            DecimalFormatSymbols symbols = new DecimalFormatSymbols(Locale.of("vi", "VN"));
            symbols.setGroupingSeparator('.');
            dinhDangSo = new DecimalFormat("#,##0", symbols);
        }

        @Override
        public Component getTableCellRendererComponent(JTable table, Object value, boolean isSelected,
                                                       boolean hasFocus, int row, int column) {
            super.getTableCellRendererComponent(table, value, isSelected, hasFocus, row, column);
            setBorder(new EmptyBorder(0, 10, 0, 10));
            String tenCot = table.getColumnName(column);
            if (value instanceof Number num) {
                setHorizontalAlignment(SwingConstants.RIGHT);
                if (tenCot != null && (tenCot.contains("%") || tenCot.toLowerCase(Locale.ROOT).contains("tỷ lệ"))) {
                    setText(String.format(Locale.US, "%.1f%%", num.doubleValue()));
                } else if (value instanceof Double || value instanceof Float) {
                    setText(dinhDangSo.format(Math.round(num.doubleValue())) + " đ");
                    setFont(getFont().deriveFont(Font.BOLD));
                } else {
                    setText(dinhDangSo.format(num.longValue()));
                }
            } else {
                setHorizontalAlignment(SwingConstants.LEFT);
            }
            return this;
        }
    }
}
