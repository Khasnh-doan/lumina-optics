<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% String _fctx=request.getContextPath(); %>
            <footer style="background:#111827; color:#9ca3af; margin-top:60px;">
                <div
                    style="max-width:1200px; margin:0 auto; padding:56px 24px 32px; display:grid; grid-template-columns:1.8fr 1fr 1fr; gap:48px;">

                    <!-- Brand -->
                    <div>
                        <a href="<%=_fctx%>/shop"
                            style="display:flex; align-items:center; gap:10px; text-decoration:none; margin-bottom:16px;">
                            <i class="fa-solid fa-glasses" style="font-size:22px; color:#1db3ab;"></i>
                            <span
                                style="font-size:16px; font-weight:800; color:#fff; text-transform:uppercase; letter-spacing:1px;">Lumina
                                Optics</span>
                        </a>
                        <p style="font-size:14px; line-height:1.7; color:#9ca3af; max-width:280px; margin-bottom:20px;">
                            Th&#432;&#417;ng hi&#7879;u k&#237;nh m&#7855;t cao c&#7845;p h&#224;ng &#273;&#7847;u
                            Vi&#7879;t Nam. Cam k&#7871;t 100% ch&#237;nh h&#227;ng.
                        </p>
                        <div style="display:flex; gap:12px;">
                            <a href="https://www.facebook.com/khanhdv05" target="_blank"
                                style="width:36px;height:36px;background:#1f2937;border-radius:50%;display:flex;align-items:center;justify-content:center;color:#9ca3af;text-decoration:none;"
                                onmouseover="this.style.background='#1db3ab';this.style.color='#fff'"
                                onmouseout="this.style.background='#1f2937';this.style.color='#9ca3af'"><i
                                    class="fa-brands fa-facebook-f" style="font-size:13px;"></i></a>
                            <a href="https://www.instagram.com/askhn.11/" target="_blank"
                                style="width:36px;height:36px;background:#1f2937;border-radius:50%;display:flex;align-items:center;justify-content:center;color:#9ca3af;text-decoration:none;"
                                onmouseover="this.style.background='#1db3ab';this.style.color='#fff'"
                                onmouseout="this.style.background='#1f2937';this.style.color='#9ca3af'"><i
                                    class="fa-brands fa-instagram" style="font-size:13px;"></i></a>
                            <a href="https://www.tiktok.com/vi-VN/" target="_blank"
                                style="width:36px;height:36px;background:#1f2937;border-radius:50%;display:flex;align-items:center;justify-content:center;color:#9ca3af;text-decoration:none;"
                                onmouseover="this.style.background='#1db3ab';this.style.color='#fff'"
                                onmouseout="this.style.background='#1f2937';this.style.color='#9ca3af'"><i
                                    class="fa-brands fa-tiktok" style="font-size:13px;"></i></a>
                        </div>
                    </div>

                    <!-- Danh muc -->
                    <div>
                        <h4
                            style="color:#fff; font-size:14px; font-weight:700; text-transform:uppercase; letter-spacing:0.8px; margin-bottom:20px;">
                            Danh m&#7909;c</h4>
                        <ul
                            style="list-style:none; padding:0; margin:0; display:flex; flex-direction:column; gap:10px;">
                            <li><a href="<%=_fctx%>/shop?catId=1"
                                    style="color:#9ca3af;text-decoration:none;font-size:14px;"
                                    onmouseover="this.style.color='#1db3ab'"
                                    onmouseout="this.style.color='#9ca3af'">K&#237;nh c&#7853;n</a></li>
                            <li><a href="<%=_fctx%>/shop?catId=2"
                                    style="color:#9ca3af;text-decoration:none;font-size:14px;"
                                    onmouseover="this.style.color='#1db3ab'"
                                    onmouseout="this.style.color='#9ca3af'">K&#237;nh vi&#7877;n</a></li>
                            <li><a href="<%=_fctx%>/shop?catId=3"
                                    style="color:#9ca3af;text-decoration:none;font-size:14px;"
                                    onmouseover="this.style.color='#1db3ab'"
                                    onmouseout="this.style.color='#9ca3af'">K&#237;nh lo&#7841;n</a></li>
                            <li><a href="<%=_fctx%>/shop?catId=4"
                                    style="color:#9ca3af;text-decoration:none;font-size:14px;"
                                    onmouseover="this.style.color='#1db3ab'"
                                    onmouseout="this.style.color='#9ca3af'">K&#237;nh r&#226;m</a></li>
                            <li><a href="<%=_fctx%>/shop?catId=5"
                                    style="color:#9ca3af;text-decoration:none;font-size:14px;"
                                    onmouseover="this.style.color='#1db3ab'"
                                    onmouseout="this.style.color='#9ca3af'">K&#237;nh &#225;p tr&#242;ng</a></li>
                        </ul>
                    </div>

                    <!-- Lien he -->
                    <div>
                        <h4
                            style="color:#fff; font-size:14px; font-weight:700; text-transform:uppercase; letter-spacing:0.8px; margin-bottom:20px;">
                            Li&#234;n h&#7879;</h4>
                        <ul
                            style="list-style:none; padding:0; margin:0; display:flex; flex-direction:column; gap:12px;">
                            <li style="display:flex; gap:10px; align-items:flex-start;">
                                <i class="fa fa-location-dot"
                                    style="color:#1db3ab; margin-top:3px; min-width:16px;"></i>
                                <span style="font-size:14px; color:#9ca3af;">&#272;H Kinh t&#7871; K&#7929; thu&#7853;t
                                    C&#244;ng nghi&#7879;p &#8212; 353 Tr&#7847;n H&#432;ng &#272;&#7841;o, P. Nam
                                    &#272;&#7883;nh, t&#7881;nh Ninh B&#236;nh</span>
                            </li>
                            <li style="display:flex; gap:10px; align-items:center;">
                                <i class="fa fa-phone" style="color:#1db3ab; min-width:16px;"></i>
                                <span style="font-size:14px; color:#9ca3af;">0974 501 068</span>
                            </li>
                            <li style="display:flex; gap:10px; align-items:center;">
                                <i class="fa fa-envelope" style="color:#1db3ab; min-width:16px;"></i>
                                <span style="font-size:14px; color:#9ca3af;">dvkhanh.dhmt17a1hn@sv.uneti.edu.vn</span>
                            </li>
                        </ul>
                    </div>

                </div>

                <div
                    style="border-top:1px solid #1f2937; max-width:1200px; margin:0 auto; padding:20px 24px; display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:12px;">
                    <span style="font-size:13px; color:#6b7280;">&copy; 2026 Lumina Optics &middot; &#272;o&#224;n
                        V&#259;n Kh&#225;nh &middot; All rights reserved.</span>
                    <div style="display:flex; align-items:center; gap:12px;">
                        <span style="font-size:12px; color:#6b7280;">Thanh to&#225;n:</span>
                        <span
                            style="background:#1f2937;color:#fff;padding:3px 10px;border-radius:4px;font-size:11px;font-weight:700;">VISA</span>
                        <span
                            style="background:#1f2937;color:#fff;padding:3px 10px;border-radius:4px;font-size:11px;font-weight:700;">MC</span>
                        <span
                            style="background:#1f2937;color:#1db3ab;padding:3px 10px;border-radius:4px;font-size:11px;font-weight:700;">VNPay</span>
                    </div>
                </div>
            </footer>