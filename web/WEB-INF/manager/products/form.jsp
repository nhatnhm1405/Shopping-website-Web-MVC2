<%-- 
    Document   : form
    Created on : Mar 16, 2026, 2:59:09 PM
    Author     : nghmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Workshop 02</title>
    </head>
    <body>
        <%@include file="/WEB-INF/common/navbar.jspf" %>
        <div class="container">
            <h2>
                <c:choose>
                    <c:when test="${requestScope.form == 'update'}">Update product</c:when>
                    <c:otherwise>Add new product</c:otherwise>
                </c:choose>
            </h2>

            <c:if test="${not empty requestScope.err}">
                <div class="alert alert-danger">
                    ${requestScope.err}
                </div>
            </c:if>

            <form method="post"
                  action="${pageContext.request.contextPath}${requestScope.form == 'update' ? '/manager/products/update' : '/manager/products/create'}"
                  class="form-horizontal">

                <div class="form-group">
                    <label class="col-sm-2 control-label">Product ID</label>
                    <div class="col-sm-10">
                        <input name="productId" class="form-control"
                               placeholder="Enter product ID"
                               value="${requestScope.productUpdate.productId}"
                               ${requestScope.form == 'update' ? 'readonly' : ''}
                               required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Product Name</label>
                    <div class="col-sm-10">
                        <input name="productName" class="form-control"
                               placeholder="Enter product name"
                               value="${requestScope.productUpdate.productName}"
                               required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Product Image</label>
                    <div class="col-sm-10">
                        <input name="productImage" class="form-control"
                               placeholder="Enter product image URL"
                               value="${requestScope.productUpdate.productImage}"
                               required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Brief</label>
                    <div class="col-sm-10">
                        <input name="brief" class="form-control"
                               placeholder="Enter brief"
                               value="${requestScope.productUpdate.brief}"
                               required>
                    </div>
                </div>

                <div class="form-group">
                    <fmt:formatDate value="${requestScope.productUpdate.postedDate}" pattern="yyyy-MM-dd" var="postedDateFormatted" />
                    <label class="col-sm-2 control-label">Posted Date</label>
                    <div class="col-sm-10">
                        <input type="date" name="postedDate" class="form-control"
                               value="${postedDateFormatted}" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Category type</label>
                    <div class="col-sm-10">
                        <select name="typeId" class="form-control" required>
                            <option value="">-- Select category --</option>
                            <c:forEach var="i" items="${requestScope.categoryList}">
                                <option value="${i.typeId}"
                                        ${requestScope.productUpdate.typeId.typeId == i.typeId ? 'selected' : ''}>
                                    ${i.categoryName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Posted by account</label>
                    <div class="col-sm-10">
                        <input class="form-control" value="${sessionScope.info.account}" readonly>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Unit</label>
                    <div class="col-sm-10">
                        <input name="unit" class="form-control"
                               placeholder="Enter unit"
                               value="${requestScope.productUpdate.unit}"
                               required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Price</label>
                    <div class="col-sm-10">
                        <input type="number" name="price" class="form-control"
                               placeholder="Enter price"
                               min="0"
                               value="${requestScope.productUpdate.price}"
                               required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Discount %</label>
                    <div class="col-sm-10">
                        <input type="number" name="discount" class="form-control"
                               placeholder="Enter discount"
                               min="0" max="100"
                               value="${requestScope.productUpdate.discount}"
                               required>
                    </div>
                </div>
                               
                <div class="form-group">
                    <label class="col-sm-2 control-label">Quantity</label>
                    <div class="col-sm-10">
                        <input type="number" name="quantity" class="form-control"
                               placeholder="Enter quantity"
                               min="0"
                               value="${requestScope.productUpdate.quantity}"
                               required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Is active?</label>
                    <div class="col-sm-10">
                        <div class="checkbox">
                            <label>
                                <input type="checkbox" name="isActive" value="true"
                                       ${requestScope.form == 'update' ? (requestScope.productUpdate.isActive ? 'checked' : '') : 'checked'}>
                                Active
                            </label>
                        </div>
                    </div>
                </div>               

                <div class="form-group">
                    <div class="col-sm-offset-2 col-sm-10">
                        <button type="submit" class="btn btn-primary">
                            Save to database
                        </button>
                        <a href="${pageContext.request.contextPath}/manager/products" class="btn btn-default">Cancel</a>
                    </div>
                </div>

            </form>
        </div>
    </body>
</html>
