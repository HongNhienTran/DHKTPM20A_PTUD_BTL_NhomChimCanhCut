package ui.component;

import util.WebHelpUtil;

import javax.swing.JButton;
import java.awt.BasicStroke;
import java.awt.Color;
import java.awt.Cursor;
import java.awt.Dimension;
import java.awt.Font;
import java.awt.Graphics;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.event.MouseAdapter;
import java.awt.event.MouseEvent;
import java.awt.geom.Ellipse2D;

public class NutHuongDan extends JButton {
    private static final Color MAU_NEN = new Color(248, 250, 252);
    private static final Color MAU_NEN_HOVER = new Color(255, 237, 213);
    private static final Color MAU_VIEN = new Color(203, 213, 225);
    private static final Color MAU_CHU = new Color(15, 41, 66);
    private static final Color MAU_CHU_HOVER = new Color(234, 88, 12);
    private boolean dangTroChuot;

    public NutHuongDan() {
        setFocusPainted(false);
        setBorderPainted(false);
        setContentAreaFilled(false);
        setOpaque(false);
        setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));
        setToolTipText("Hướng dẫn sử dụng (F1)");
        setPreferredSize(new Dimension(36, 36));
        addActionListener(e -> WebHelpUtil.moHuongDan(this));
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

        float size = Math.min(getWidth(), getHeight()) - 1.5f;
        Ellipse2D circle = new Ellipse2D.Float(0.75f, 0.75f, size, size);
        g2.setColor(dangTroChuot ? MAU_NEN_HOVER : MAU_NEN);
        g2.fill(circle);
        g2.setColor(dangTroChuot ? MAU_CHU_HOVER : MAU_VIEN);
        g2.setStroke(new BasicStroke(1.2f));
        g2.draw(circle);
        g2.setFont(new Font("Segoe UI", Font.BOLD, 16));
        g2.setColor(dangTroChuot ? MAU_CHU_HOVER : MAU_CHU);
        String text = "?";
        int x = (getWidth() - g2.getFontMetrics().stringWidth(text)) / 2;
        int y = (getHeight() - g2.getFontMetrics().getHeight()) / 2 + g2.getFontMetrics().getAscent();
        g2.drawString(text, x, y);
        g2.dispose();
    }
}
