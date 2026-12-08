package util;

import javax.swing.AbstractAction;
import javax.swing.BorderFactory;
import javax.swing.JComponent;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JOptionPane;
import javax.swing.JPanel;
import javax.swing.JTextField;
import javax.swing.KeyStroke;
import java.awt.BorderLayout;
import java.awt.Component;
import java.awt.Desktop;
import java.awt.event.ActionEvent;
import java.awt.event.KeyEvent;
import java.net.URI;

public final class WebHelpUtil {
    private static final String URL_HUONG_DAN = "https://hdsd-pengugarage.vercel.app";
    private static final String LENH_MO_HUONG_DAN = "mo-huong-dan-su-dung";

    private WebHelpUtil() {
    }

    public static void moHuongDan(Component parent) {
        try {
            if (!Desktop.isDesktopSupported()) {
                hienThiLienKet(parent, null);
                return;
            }
            Desktop desktop = Desktop.getDesktop();
            if (!desktop.isSupported(Desktop.Action.BROWSE)) {
                hienThiLienKet(parent, null);
                return;
            }
            desktop.browse(new URI(URL_HUONG_DAN));
        } catch (Exception ex) {
            hienThiLienKet(parent, ex);
        }
    }

    public static void ganPhimTatF1(JFrame frame) {
        frame.getRootPane().getInputMap(JComponent.WHEN_IN_FOCUSED_WINDOW)
                .put(KeyStroke.getKeyStroke(KeyEvent.VK_F1, 0), LENH_MO_HUONG_DAN);
        frame.getRootPane().getActionMap().put(LENH_MO_HUONG_DAN, new AbstractAction() {
            @Override
            public void actionPerformed(ActionEvent e) {
                moHuongDan(frame);
            }
        });
    }

    private static void hienThiLienKet(Component parent, Exception loi) {
        JPanel noiDung = new JPanel(new BorderLayout(0, 8));
        noiDung.setBorder(BorderFactory.createEmptyBorder(4, 4, 4, 4));
        String thongBao = loi == null
                ? "Máy tính không hỗ trợ mở trình duyệt tự động. Hãy sao chép đường dẫn sau:"
                : "Không thể mở trình duyệt tự động. Hãy sao chép đường dẫn sau:";
        noiDung.add(new JLabel(thongBao), BorderLayout.NORTH);
        JTextField truongLienKet = new JTextField(URL_HUONG_DAN, 38);
        truongLienKet.setEditable(true);
        noiDung.add(truongLienKet, BorderLayout.CENTER);
        JOptionPane.showMessageDialog(parent, noiDung,
                "Hướng dẫn sử dụng Pengu Garage", JOptionPane.WARNING_MESSAGE);
        truongLienKet.requestFocusInWindow();
        truongLienKet.selectAll();
    }
}
