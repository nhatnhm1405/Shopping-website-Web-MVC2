<%-- 
    Document   : list
    Created on : Mar 16, 2026, 2:59:00 PM
    Author     : nghmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Workshop 02</title>
        <style>
            /* Card clickable */
            .p-card-link {
                display:block;
                color: inherit;
                text-decoration: none;
            }
            .p-card-link:hover {
                text-decoration: none;
            }

            /* Card frame */
            .p-card {
                border: 1px solid #e5e5e5;
                border-radius: 8px;
                overflow: hidden;
                margin-bottom: 20px;
                background: #fff;
                transition: transform .08s ease;
            }
            .p-card:hover {
                transform: translateY(-2px);
            }

            /* Fixed image frame */
            .p-img-frame {
                width: 100%;
                height: 200px;          /* fixed height */
                background: #f7f7f7;
                display: flex;
                align-items: center;
                justify-content: center;
                overflow: hidden;
            }
            .p-img-frame img {
                width: 100%;
                height: 100%;
                object-fit: cover;      /* crop cho đều khung */
                display: block;
            }

            .p-body {
                padding: 12px 12px 14px;
            }
            .p-name {
                font-size: 16px;
                font-weight: 600;
                margin: 0 0 8px;
                line-height: 1.2;
                height: 38px;           /* clamp 2 dòng kiểu "thô" */
                overflow: hidden;
            }
            .p-price {
                font-size: 15px;
                margin: 0;
            }
            .p-discount {
                margin-top: 6px;
            }
            .p-badge {
                display: inline-block;
                padding: 3px 8px;
                border-radius: 999px;
                background: #d9534f;    /* bootstrap danger-ish */
                color: #fff;
                font-size: 12px;
            }

            /* spacing: mỗi row bootstrap 3 cần clear */
            .p-clear {
                clear: both;
            }
        </style>
    </head>
    <body>
        <%@include file="/WEB-INF/common/navbar.jspf" %>
        <div class="container">
            <h2>Product Portfolio</h2>

            <c:if test="${empty requestScope.productList}">
                <div class="alert alert-info">No products found.</div>
            </c:if>
                
            <div class="row" style="margin-bottom: 20px; display: flex; align-items: end;">
                <div class="col-sm-2">
                    <a class="btn btn-primary" href="${pageContext.request.contextPath}/manager/products/create">
                        Add product
                    </a>
                </div>

                <div class="col-sm-7">
                    <form action="${pageContext.request.contextPath}/manager/products/search" method="get" class="form-inline">
                        <input type="text" name="keyword" class="form-control"
                               placeholder="Search by keyword..."
                               value="${param.keyword}" style="width: 80%;">
                    </form>
                </div>

                <form action="${pageContext.request.contextPath}/manager/products/filter" method="get">
                    <select name="filter" class="form-control" onchange="this.form.submit()">
                        <option value="">Filter by...</option>
                        <option value="isDiscount" ${param.filter == 'isDiscount' ? 'selected' : ''}>Is Discount</option>
                        <option value="lowIncome" ${param.filter == 'lowIncome' ? 'selected' : ''}>Less than 5.000.000 VND</option>
                        <option value="mediumIncome" ${param.filter == 'mediumIncome' ? 'selected' : ''}>5.000.000 - 15.000.000 VND</option>
                        <option value="highIncome" ${param.filter == 'highIncome' ? 'selected' : ''}>More than 15.000.000VND</option>
                    </select>
                </form>
                    
                <form action="${pageContext.request.contextPath}/manager/products/sort" method="get">
                    <select name="sort" class="form-control" onchange="this.form.submit()">
                        <option value="">Sort by...</option>
                        <option value="priceAsc" ${param.sort == 'priceAsc' ? 'selected' : ''}>Price ↑</option>
                        <option value="priceDesc" ${param.sort == 'priceDesc' ? 'selected' : ''}>Price ↓</option>
                        <option value="nameAsc" ${param.sort == 'nameAsc' ? 'selected' : ''}>Name A-Z</option>
                        <option value="nameDesc" ${param.sort == 'nameDesc' ? 'selected' : ''}>Name Z-A</option>
                    </select>
                </form>    
            </div>    

            <c:forEach var="p" items="${productList}" varStatus="st">
                <div class="col-sm-3 col-xs-6">
                    <a class="p-card-link"
                       href="${pageContext.request.contextPath}/manager/products/details?productId=${p.productId}">
                        <div class="p-card">
                            <div class="p-img-frame">
                                <img src="${pageContext.request.contextPath}${p.productImage}"
                                     alt="${p.productName}">
                            </div>

                            <div class="p-body">
                                <p class="p-name">${p.productName}</p>

                                <p class="p-price">
                                    <strong>
                                        <fmt:formatNumber value="${p.price}" type="number"/>
                                    </strong>
                                    <span class="text-muted"> / ${p.unit}</span>
                                </p>

                                <c:if test="${p.discount > 0}">
                                    <div class="p-discount">
                                        <span class="p-badge">-${p.discount}%</span>
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </a>
                </div>

                <!-- clear float sau mỗi 4 item để xuống hàng đẹp -->
                <c:if test="${(st.index + 1) % 4 == 0}">
                    <div class="p-clear"></div>
                </c:if>
            </c:forEach>

            <div class="p-clear"></div>
        </div>
    </body>
</html>
