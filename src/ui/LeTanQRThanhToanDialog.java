package ui;

import util.SePayService;

import javax.imageio.ImageIO;
import javax.swing.Box;
import javax.swing.BoxLayout;
import javax.swing.ImageIcon;
import javax.swing.JButton;
import javax.swing.JDialog;
import javax.swing.JLabel;
import javax.swing.JOptionPane;
import javax.swing.JPanel;
import javax.swing.SwingConstants;
import javax.swing.SwingUtilities;
import javax.swing.SwingWorker;
import javax.swing.Timer;
import javax.swing.border.EmptyBorder;
import java.awt.BorderLayout;
import java.awt.Color;
import java.awt.Component;
import java.awt.Dimension;
import java.awt.FlowLayout;
import java.awt.Font;
import java.awt.Image;
import java.awt.Window;
import java.awt.event.WindowAdapter;
import java.awt.event.WindowEvent;
import java.net.URI;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.util.Locale;

public final class LeTanQRThanhToanDialog {
    private static final Color XANH_DAM = new Color(15, 41, 66);
    private static final Color CAM = new Color(234, 106, 31);
    private static final Color CHU_PHU = new Color(100, 116, 139);
    private static final Color CHU_MO = new Color(148, 163, 184);
    private static final Color DO = new Color(220, 38, 38);
    private static final Color XANH_LA = new Color(16, 185, 129);

    private LeTanQRThanhToanDialog() {}

    /** Trả về true khi đã nhận tiền (tự động qua SePay hoặc xác nhận thủ công). */
    public static boolean hienThi(Window cuaSoCha, double soTien) {
        DecimalFormatSymbols ky = new DecimalFormatSymbols(Locale.of("vi", "VN"));
        ky.setGroupingSeparator('.');
        DecimalFormat df = new DecimalFormat("#,##0", ky);

        final long soTienLamTron = Math.round(soTien);
        final String noiDung = SePayService.taoNoiDung();
        final boolean[] daXacNhan = {false};
        final boolean[] dangKiemTra = {false};
        final long batDau = System.currentTimeMillis();
        final long THOI_GIAN_CHO_MS = 5 * 60 * 1000L;

        JDialog dialog = new JDialog(cuaSoCha, "Thanh toán chuyển khoản", JDialog.ModalityType.APPLICATION_MODAL);
        dialog.setSize(600, 680);
        dialog.setMinimumSize(new Dimension(560, 640));
        dialog.setLocationRelativeTo(cuaSoCha);
        dialog.setLayout(new BorderLayout(10, 10));

        JPanel pnlChinh = new JPanel();
        pnlChinh.setLayout(new BoxLayout(pnlChinh, BoxLayout.Y_AXIS));
        pnlChinh.setBackground(Color.WHITE);
        pnlChinh.setBorder(new EmptyBorder(20, 25, 15, 25));

        JLabel lblTieuDe = nhan("QUÉT MÃ QR ĐỂ THANH TOÁN", 17, Font.BOLD, XANH_DAM);
        JLabel lblSoTien = nhan(df.format(soTienLamTron) + " đ", 25, Font.BOLD, CAM);
        JLabel lblHuongDan = nhan("Mở ứng dụng ngân hàng, quét mã (số tiền & nội dung đã điền sẵn)", 12, Font.PLAIN, CHU_PHU);
        JLabel lblNoiDung = nhan("Nội dung CK: " + noiDung + "  |  " + SePayService.NGAN_HANG
                + " - " + SePayService.SO_TAI_KHOAN, 12, Font.PLAIN, CHU_PHU);
        JLabel lblTrangThai = nhan("ĐANG CHỜ KHÁCH CHUYỂN KHOẢN...", 12, Font.BOLD, new Color(217, 145, 20));

        JLabel lblQR = new JLabel("Đang tải mã QR...", SwingConstants.CENTER);
        lblQR.setPreferredSize(new Dimension(250, 250));
        lblQR.setMaximumSize(new Dimension(250, 250));
        lblQR.setAlignmentX(Component.CENTER_ALIGNMENT);
        lblQR.setForeground(CHU_MO);

        pnlChinh.add(lblTieuDe);
        pnlChinh.add(Box.createVerticalStrut(12));
        pnlChinh.add(lblSoTien);
        pnlChinh.add(Box.createVerticalStrut(8));
        pnlChinh.add(lblHuongDan);
        pnlChinh.add(Box.createVerticalStrut(12));
        pnlChinh.add(lblQR);
        pnlChinh.add(Box.createVerticalStrut(10));
        pnlChinh.add(lblNoiDung);
        pnlChinh.add(Box.createVerticalStrut(12));
        pnlChinh.add(lblTrangThai);

        // Tải ảnh QR ở luồng nền
        new SwingWorker<ImageIcon, Void>() {
            @Override protected ImageIcon doInBackground() throws Exception {
                Image img = ImageIO.read(URI.create(SePayService.taoUrlQR(soTienLamTron, noiDung)).toURL());
                return new ImageIcon(img.getScaledInstance(250, 250, Image.SCALE_SMOOTH));
            }
            @Override protected void done() {
                try {
                    lblQR.setText(null);
                    lblQR.setIcon(get());
                } catch (Exception ex) {
                    ex.printStackTrace();
                    lblQR.setText("<html><center>Không tải được mã QR.<br>Kiểm tra kết nối Internet.</center></html>");
                }
            }
        }.execute();

        JPanel pnlNut = new JPanel(new FlowLayout(FlowLayout.CENTER, 14, 12));
        pnlNut.setBackground(Color.WHITE);
        pnlNut.setBorder(new EmptyBorder(6, 20, 14, 20));

        JButton btnXacNhan = new JButton("XÁC NHẬN THỦ CÔNG");
        btnXacNhan.setFont(new Font("Segoe UI", Font.BOLD, 12));
        btnXacNhan.setPreferredSize(new Dimension(220, 42));
        btnXacNhan.setFocusPainted(false);
        btnXacNhan.setBorderPainted(false);
        btnXacNhan.setForeground(Color.WHITE);
        btnXacNhan.setBackground(XANH_LA);
        btnXacNhan.setToolTipText("Chỉ dùng khi hệ thống không nhận được thông báo giao dịch tự động");

        JButton btnHuy = new JButton("Hủy");
        btnHuy.setPreferredSize(new Dimension(130, 42));
        btnHuy.setFont(new Font("Segoe UI", Font.BOLD, 12));
        btnHuy.setForeground(DO);
        btnHuy.setBackground(new Color(254, 242, 242));
        btnHuy.setFocusPainted(false);

        pnlNut.add(btnHuy);
        pnlNut.add(btnXacNhan);

        // Kiểm tra SePay mỗi 3 giây
        Timer timerKiemTra = new Timer(3000, null);
        timerKiemTra.addActionListener(e -> {
            if (System.currentTimeMillis() - batDau > THOI_GIAN_CHO_MS) {
                timerKiemTra.stop();
                lblTrangThai.setText("HẾT THỜI GIAN CHỜ - VUI LÒNG ĐÓNG VÀ THỬ LẠI");
                lblTrangThai.setForeground(DO);
                return;
            }
            if (dangKiemTra[0]) return;
            dangKiemTra[0] = true;
            new SwingWorker<Boolean, Void>() {
                @Override protected Boolean doInBackground() throws Exception {
                    return SePayService.daNhanTien(soTienLamTron, noiDung);
                }
                @Override protected void done() {
                    dangKiemTra[0] = false;
                    try {
                        if (get() && timerKiemTra.isRunning()) {
                            timerKiemTra.stop();
                            daXacNhan[0] = true;
                            lblTrangThai.setText("✔ ĐÃ NHẬN ĐỦ TIỀN - ĐANG LẬP HÓA ĐƠN...");
                            lblTrangThai.setForeground(XANH_LA);
                            btnXacNhan.setEnabled(false);
                            btnHuy.setEnabled(false);
                            Timer dong = new Timer(1200, ev -> dialog.dispose());
                            dong.setRepeats(false);
                            dong.start();
                        }
                    } catch (Exception ex) {
                        Throwable goc = ex.getCause() != null ? ex.getCause() : ex;
                        lblTrangThai.setText("Lỗi kiểm tra giao dịch: " + goc.getMessage());
                        lblTrangThai.setForeground(DO);
                    }
                }
            }.execute();
        });

        btnXacNhan.addActionListener(e -> {
            int chon = JOptionPane.showConfirmDialog(dialog,
                    "Bạn đã kiểm tra tài khoản ngân hàng và xác nhận đã nhận đủ "
                            + df.format(soTienLamTron) + " đ từ khách hàng?",
                    "Xác nhận thanh toán thủ công", JOptionPane.YES_NO_OPTION, JOptionPane.QUESTION_MESSAGE);
            if (chon == JOptionPane.YES_OPTION) {
                daXacNhan[0] = true;
                dialog.dispose();
            }
        });
        btnHuy.addActionListener(e -> dialog.dispose());

        dialog.addWindowListener(new WindowAdapter() {
            @Override public void windowClosed(WindowEvent e) { timerKiemTra.stop(); }
        });

        dialog.add(pnlChinh, BorderLayout.CENTER);
        dialog.add(pnlNut, BorderLayout.SOUTH);
        dialog.setDefaultCloseOperation(JDialog.DISPOSE_ON_CLOSE);

        timerKiemTra.start();
        dialog.setVisible(true);   // modal: chặn đến khi dialog đóng
        return daXacNhan[0];
    }

    private static JLabel nhan(String text, int size, int style, Color mau) {
        JLabel l = new JLabel(text);
        l.setFont(new Font("Segoe UI", style, size));
        l.setForeground(mau);
        l.setAlignmentX(Component.CENTER_ALIGNMENT);
        return l;
    }
}