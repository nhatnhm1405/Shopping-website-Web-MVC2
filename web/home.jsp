<%-- 
    Document   : home
    Created on : Mar 14, 2026, 1:31:38 AM
    Author     : nghmi
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Workshop 02</title>

        <style>
            .page-wrap {
                margin-top: 25px;
            }

            .card {
                background: #fff;
                border: 1px solid #eee;
                border-radius: 10px;
                padding: 18px 20px;
                margin-bottom: 18px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.04);
            }

            .title {
                margin: 0 0 6px 0;
                font-size: 22px; /* không quá lớn */
                font-weight: 700;
                color: #2a5298;
            }

            .subtitle {
                margin: 0;
                color: #666;
            }

            .quick-links a {
                display: inline-block;
                margin: 8px 12px 0 0;
                padding: 10px 18px;
                border-radius: 22px;
                border: 2px solid #2a5298;
                color: #2a5298;
                font-weight: 700;
                text-decoration: none;
                transition: .2s;
            }

            .quick-links a:hover {
                background: #2a5298;
                color: #fff;
            }

            .kv {
                margin-top: 10px;
            }

            .kv .row {
                margin-bottom: 8px;
            }
            .kv .k {
                color: #666;
            }
            .kv .v {
                font-weight: 400;
                color: #222;
            }

            .bold {
                font-weight: 700;
            }

            .muted {
                color: #777;
            }
        </style>
    </head>

    <body>
        <%@include file="WEB-INF/common/navbar.jspf" %>
        <c:if test="${empty sessionScope.info}">
            <jsp:forward page="/login.jsp"></jsp:forward>
        </c:if>
        <div class="container page-wrap">

            <!-- DIV 1: Intro -->
            <div class="card">
                <div class="title">Welcome to Product Intro App</div>
                <p class="subtitle">
                    This app is made by <b>Nguyễn Huỳnh Minh Nhật</b> —
                    Student ID: <b>SE200024</b>
                </p>
            </div>

            <!-- DIV 2: Quick links -->
            <div class="card quick-links">
                <div class="title" style="font-size:18px; margin-bottom: 6px; color:#333;">
                    You can view:
                </div>
                <c:if test="${sessionScope.info.roleInSystem == 1}">
                    <a href="${pageContext.request.contextPath}/admin/accounts">Accounts</a>
                    <a href="${pageContext.request.contextPath}/admin/categories">Categories</a>
                    <a href="${pageContext.request.contextPath}/manager/products">Product Portfolio</a>
                    <a href="${pageContext.request.contextPath}/manager/orders">Orders</a>
                    <a href="${pageContext.request.contextPath}/manager/dashboard">Dashboard</a>

                </c:if>

                <c:if test="${sessionScope.info.roleInSystem == 2}">
                    <a href="${pageContext.request.contextPath}/manager/products">Product Management</a>
                    <a href="${pageContext.request.contextPath}/manager/orders">Orders Information</a>
                    <a href="${pageContext.request.contextPath}/manager/dashboard">Dashboard</a>
                </c:if>

                <c:if test="${sessionScope.info.roleInSystem == 3}">
                    <a href="${pageContext.request.contextPath}/productportfolio">Product Portfolio</a>
                    <a href="${pageContext.request.contextPath}/customer/cart">Cart Shop</a>
                    <a href="${pageContext.request.contextPath}/customer/orders">Orders</a>
                </c:if>

            </div>

            <!-- DIV 3: Account details -->
            <div class="card">  
                <div class="title" style="font-size:18px; margin-bottom: 6px; color:#333;">
                    Your account details
                </div>

                <c:set var="u" value="${sessionScope.info}" />

                <c:choose>
                    <c:when test="${empty u}">
                        <p class="muted">
                            You are not logged in. Please login to see your account details.
                        </p>
                        <a class="btn btn-primary" href="login.jsp">Go to Login</a>
                    </c:when>

                    <c:otherwise>
                        <div class="kv">
                            <div class="row">
                                <div class="col-sm-3 k">Account</div>
                                <div class="col-sm-9 v">${u.account}</div>
                            </div>

                            <div class="row">
                                <div class="col-sm-3 k">Full name</div>
                                <div class="col-sm-9 v">
                                    <span class="bold">${u.firstName}</span> ${u.lastName}
                                </div>                            
                            </div>

                            <div class="row">
                                <fmt:formatDate value="${u.birthday}" pattern="yyyy-MM-dd" var="birthdayFormatted" />
                                <div class="col-sm-3 k">Birthday</div>
                                <div class="col-sm-9 v">${birthdayFormatted}</div>
                            </div>

                            <div class="row">
                                <div class="col-sm-3 k">Gender</div>
                                <div class="col-sm-9 v">${u.gender ? "Male" : "Female"}</div>
                            </div>

                            <div class="row">
                                <div class="col-sm-3 k">Phone</div>
                                <div class="col-sm-9 v">${u.phone}</div>
                            </div>

                            <div class="row">
                                <div class="col-sm-3 k">Role</div>
                                <div class="col-sm-9 v">
                                    ${u.roleInSystem == 1 ? "Administrator" : (u.roleInSystem == 2 ? "Manager" : "Customer")}
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-sm-3 k">Status</div>
                                <div class="col-sm-9 v">${u.isUse ? "Active" : "Offline"}</div>
                            </div>  
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </body>
</html>

