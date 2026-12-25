<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <%@ include file="_layout.jsp" %>
                <div class="lumina-admin-header">
                    <div class="la-title-wrap">
                        <div class="la-icon"><i class="fa-regular fa-star"></i></div>
                        <div>
                            <h2>Qu&#7843;n l&#253; &#273;&#225;nh gi&#225;</h2>
                            <p>Ki&#7875;m duy&#7879;t v&#224; x&#243;a c&#225;c &#273;&#225;nh gi&#225; kh&#244;ng
                                ph&#249; h&#7907;p</p>
                        </div>
                    </div>
                </div>

                <c:if test="${param.toast == 'deleted'}">
                    <div
                        style="background:#ecfdf5; border:1px solid #6ee7b7; color:#065f46; padding:12px 20px; border-radius:8px; margin-bottom:20px; display:flex; align-items:center; gap:10px;">
                        <i class="fa fa-check-circle"></i> &#272;&#227; x&#243;a &#273;&#225;nh gi&#225; th&#224;nh
                        c&#244;ng.
                    </div>
                </c:if>

                <div class="la-card">
                    <div class="la-card-header">
                        <h3><i class="fa fa-list" style="color:#1db3ab"></i> T&#7845;t c&#7843; &#273;&#225;nh gi&#225;
                        </h3>
                    </div>
                    <div class="tbl-wrap">
                        <table class="tbl la-tbl">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>S&#7843;n ph&#7849;m</th>
                                    <th>Kh&#225;ch h&#224;ng</th>
                                    <th>Sao</th>
                                    <th>N&#7897;i dung</th>
                                    <th>Ng&#224;y</th>
                                    <th>Thao t&#225;c</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty reviews}">
                                        <tr>
                                            <td colspan="7" style="text-align:center; padding:40px; color:#94a3b8;">
                                                <i class="fa fa-comment-slash"
                                                    style="font-size:32px; color:#e2e8f0; display:block; margin-bottom:12px;"></i>
                                                Ch&#432;a c&#243; &#273;&#225;nh gi&#225; n&#224;o
                                            </td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="rv" items="${reviews}">
                                            <tr>
                                                <td><code class="la-code">#${rv.id}</code></td>
                                                <td style="font-weight:600; color:#1e293b;">${rv.productName}</td>
                                                <td>${rv.userName}</td>
                                                <td>
                                                    <span style="color:#f59e0b;">
                                                        <c:forEach begin="1" end="${rv.rating}"><i
                                                                class="fa fa-star"></i></c:forEach>
                                                        <c:if test="${rv.rating < 5}">
                                                            <c:forEach begin="${rv.rating + 1}" end="5"><i
                                                                    class="fa-regular fa-star"
                                                                    style="color:#d1d5db;"></i></c:forEach>
                                                        </c:if>
                                                    </span>
                                                    <span style="font-size:12px; color:#6b7280;">
                                                        (${rv.rating}/5)</span>
                                                </td>
                                                <td style="max-width:260px; color:#475569;">${rv.comment}</td>
                                                <td style="font-size:12px; color:#94a3b8; white-space:nowrap;">
                                                    ${rv.createdAt}</td>
                                                <td>
                                                    <form method="post"
                                                        action="${pageContext.request.contextPath}/admin/reviews"
                                                        onsubmit="return confirm('X&#243;a &#273;&#225;nh gi&#225; n&#224;y?');"
                                                        style="display:inline;">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id" value="${rv.id}">
                                                        <button type="submit" class="la-btn-del" title="X&#243;a"><i
                                                                class="fa fa-trash-can"></i></button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

                <style>
                    .la-btn-del {
                        background: #fef2f2;
                        color: #dc2626;
                        border: 1px solid #fecaca;
                        border-radius: 6px;
                        padding: 6px 12px;
                        cursor: pointer;
                        font-size: 13px;
                        transition: 0.2s;
                    }

                    .la-btn-del:hover {
                        background: #dc2626;
                        color: white;
                    }
                </style>

                <%@ include file="_end.jsp" %>