<%-- 
    Document   : form
    Created on : Mar 14, 2026, 4:32:38 PM
    Author     : nghmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Workshop02</title>
    </head>
    <body>
        <%@include file="/WEB-INF/common/navbar.jspf" %>
        <div class="container">
            <h2>
                <c:choose>
                    <c:when test="${requestScope.form == 'update'}">Update category</c:when>
                    <c:otherwise>Add new category</c:otherwise>
                </c:choose>
            </h2>

            <c:if test="${not empty requestScope.err}">
                <div class="alert alert-danger">
                    ${requestScope.err}
                </div>
            </c:if>

            <form method="post"
                  action="${pageContext.request.contextPath}${requestScope.form == 'update' ? '/admin/categories/update' : '/admin/categories/create'}"
                  class="form-horizontal">

                <div class="form-group">
                    <label class="col-sm-2 control-label">Type ID</label>
                    <div class="col-sm-10">
                        <c:if test="${requestScope.form == 'update'}">
                            <input class="form-control"
                                   value="${requestScope.categoryUpdate.typeId}" readonly>
                            <input type="hidden" name="typeId"
                                   value="${requestScope.categoryUpdate.typeId}">
                        </c:if>

                        <c:if test="${requestScope.form != 'update'}">
                            <input class="form-control" value="Auto generated" readonly>
                        </c:if>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Category name</label>
                    <div class="col-sm-10">
                        <input name="categoryName" class="form-control"
                               placeholder="Enter category name"
                               value="${requestScope.categoryUpdate.categoryName}" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Memo</label>
                    <div class="col-sm-10">
                        <input name="memo" class="form-control"
                               placeholder="Enter memo"
                               value="${requestScope.categoryUpdate.memo}" required>
                    </div>
                </div>

                <div class="form-group">
                    <div class="col-sm-offset-2 col-sm-10">
                        <button type="submit" class="btn btn-primary">
                            Save to database
                        </button>
                        <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-default">
                            Cancel
                        </a>
                    </div>
                </div>
            </form>
        </div>
    </body>
</html>

