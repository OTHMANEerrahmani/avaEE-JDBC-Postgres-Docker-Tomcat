<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Student Form</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>Student Management</h1>
        <h2>
            <c:if test="${student != null}">
                Edit Student
            </c:if>
            <c:if test="${student == null}">
                Add New Student
            </c:if>
        </h2>

        <c:if test="${student != null}">
            <form action="students?action=update" method="post">
            <input type="hidden" name="id" value="<c:out value='${student.id}' />" />
        </c:if>
        <c:if test="${student == null}">
            <form action="students?action=insert" method="post">
        </c:if>

        <table class="form-table">
            <tr>
                <th>Name: </th>
                <td>
                    <input type="text" name="name" size="45"
                            value="<c:out value='${student.name}' />"
                        />
                </td>
            </tr>
            <tr>
                <td colspan="2" class="form-center">
                    <input type="submit" value="Save" />
                </td>
            </tr>
        </table>
        </form>
    </div>
</body>
</html>

