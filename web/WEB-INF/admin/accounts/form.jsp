<%-- 
    Document   : form
    Created on : Mar 14, 2026, 1:37:12 PM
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
                    <c:when test="${requestScope.form == 'update'}">Update account</c:when>
                    <c:otherwise>Add new account</c:otherwise>
                </c:choose>
            </h2>

            <c:if test="${not empty requestScope.err}">
                <div class="alert alert-danger">
                    ${requestScope.err}
                </div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}${requestScope.form == 'update' ? '/admin/accounts/update' : '/admin/accounts/create'}" class="form-horizontal">

                <div class="form-group">
                    <label class="col-sm-2 control-label">Account</label>
                    <div class="col-sm-10">
                        <input name="account" class="form-control" placeholder="Enter account name" value="${requestScope.accountUpdate.account}" ${requestScope.form == 'update' ? 'readonly' : ''} required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Password</label>
                    <div class="col-sm-10">
                        <input name="pass" class="form-control"
                               placeholder="Enter password" value="${requestScope.accountUpdate.pass}" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Last name</label>
                    <div class="col-sm-10">
                        <input name="lastName" class="form-control"
                               placeholder="Enter last name" value="${requestScope.accountUpdate.lastName}" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">First name</label>
                    <div class="col-sm-10">
                        <input name="firstName" class="form-control"
                               placeholder="Enter first name" value="${requestScope.accountUpdate.firstName}" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Phone</label>
                    <div class="col-sm-10">
                        <input name="phone" class="form-control"
                               placeholder="Enter phone" value="${requestScope.accountUpdate.phone}" required>
                    </div>
                </div>

                <div class="form-group">
                    <fmt:formatDate value="${requestScope.accountUpdate.birthday}" pattern="yyyy-MM-dd" var="birthdayFormatted" />
                    <label class="col-sm-2 control-label">Birthday</label>
                    <div class="col-sm-10">
                        <input type="date" name="birthday" class="form-control" value="${birthdayFormatted}" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Gender</label>
                    <div class="col-sm-10">
                        <label class="radio-inline">
                            <input type="radio" name="gender" value="true" ${requestScope.accountUpdate.gender ? "checked" : ""} required> Male
                        </label>
                        <label class="radio-inline">
                            <input type="radio" name="gender" value="false" ${requestScope.form == 'update' and !requestScope.accountUpdate.gender ? "checked" : ""} required> Female
                        </label>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Role in system</label>
                    <div class="col-sm-10">
                        <select name="roleInSystem" class="form-control" required>
                            <option value="">-- Select role --</option>
                            <option value="1" ${requestScope.accountUpdate.roleInSystem == 1 ? "selected" : ""}>Administrator</option>
                            <option value="2" ${requestScope.accountUpdate.roleInSystem == 2 ? "selected" : ""}>Manager</option>
                            <option value="3" ${requestScope.accountUpdate.roleInSystem == 3 ? "selected" : ""}>Customer</option>

                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 control-label">Is active?</label>
                    <div class="col-sm-10">
                        <div class="checkbox">
                            <label>
                                <input type="checkbox" name="isUse" value="true" ${requestScope.accountUpdate.isUse ? "checked" : ""}> Active
                            </label>
                        </div>
                    </div>
                </div>

                <div class="form-group">
                    <div class="col-sm-offset-2 col-sm-10">
                        <button type="submit" class="btn btn-primary">
                            Save to database
                        </button>
                        <a href="${pageContext.request.contextPath}/admin/accounts" class="btn btn-default">Cancel</a>
                    </div>
                </div>
            </form>
        </div>
    </body>
</html>
