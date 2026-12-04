package util;

import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class SePayService {
    public static final String SO_TAI_KHOAN = "101882623525";
    public static final String NGAN_HANG = "VietinBank";
    private static final String API_TOKEN = "IVCYTDXW8RZGBYJRKHLHGDR2TM9X0S3LCUOTMM5OKBN6CQQTGWXPZY3IB9ZN1AUS";

    private static final HttpClient HTTP = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(5)).build();
    private static final Pattern P_NOI_DUNG =
            Pattern.compile("\"transaction_content\"\\s*:\\s*\"(.*?)\"");
    private static final Pattern P_TIEN =
            Pattern.compile("\"amount_in\"\\s*:\\s*\"?([0-9.]+)\"?");

    private SePayService() {}

    /** Nội dung chuyển khoản: chỉ chữ + số (ngân hàng hay xóa ký tự đặc biệt như dấu '-'). */
    public static String taoNoiDung() {
        return "SEVQR PENGU" + LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyMMddHHmmss"));
    }

    public static String taoUrlQR(long soTien, String noiDung) {
        return "https://qr.sepay.vn/img?acc=" + enc(SO_TAI_KHOAN)
                + "&bank=" + enc(NGAN_HANG)
                + "&amount=" + soTien
                + "&des=" + enc(noiDung)
                + "&template=compact";
    }

    /** Gọi API SePay, trả true nếu có giao dịch tiền vào khớp nội dung và đủ số tiền. */
    public static boolean daNhanTien(long soTien, String noiDung) throws Exception {
        if (API_TOKEN == null || API_TOKEN.isBlank()) {
            throw new IllegalStateException("Chưa cấu hình biến môi trường SEPAY_API_TOKEN");
        }
        HttpRequest req = HttpRequest.newBuilder()
                .uri(URI.create("https://my.sepay.vn/userapi/transactions/list?account_number="
                        + enc(SO_TAI_KHOAN) + "&limit=20"))
                .header("Authorization", "Bearer " + API_TOKEN)
                .header("Content-Type", "application/json")
                .timeout(Duration.ofSeconds(8))
                .GET().build();
        HttpResponse<String> res = HTTP.send(req, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
        if (res.statusCode() != 200) {
            throw new IllegalStateException("SePay trả về mã " + res.statusCode());
        }

        String key = noiDung.replaceAll("[^A-Za-z0-9]", "").toUpperCase();
        for (String gd : res.body().split("\\},\\s*\\{")) {      // tách từng giao dịch
            Matcher mNd = P_NOI_DUNG.matcher(gd);
            Matcher mTien = P_TIEN.matcher(gd);
            if (mNd.find() && mTien.find()) {
                String nd = mNd.group(1).replaceAll("[^A-Za-z0-9]", "").toUpperCase();
                long tien = Math.round(Double.parseDouble(mTien.group(1)));
                if (nd.contains(key) && tien >= soTien) {
                    return true;
                }
            }
        }
        return false;
    }

    private static String enc(String s) {
        return URLEncoder.encode(s, StandardCharsets.UTF_8);
    }
}