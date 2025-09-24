<%@page import="com.TODOApplication.Entity.Todo"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<!doctype html>
<html>
<head>
<meta charset="utf-8" />
<title>Todo list</title>
<style>
/* General Page Styling */
body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	padding: 40px;
	display: flex;
	flex-direction: column;
	align-items: center;
	min-height: 100vh;
	background-image: url('https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80');
	background-size: cover;
	background-repeat: no-repeat;
}

h1 {
	text-align: center;
	margin-bottom: 20px;
	font-size: 2rem;
	color: #2c3e50;
}

/* Button Styling */
.btn {
	display: inline-block;
	background: #3498db;
	color: white;
	padding: 8px 16px;
	margin: 5px;
	border-radius: 8px;
	text-decoration: none;
	font-weight: 600;
	border: none;
	box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
	transition: background 0.3s ease-in-out, transform 0.1s ease-in-out;
}

.btn:hover {
	background: #2980b9;
	transform: scale(1.03);
}

/* Table Styling */
table {
	width: 90%;
	max-width: 900px;
	border-collapse: collapse;
	margin-top: 20px;
	background: white;
	border-radius: 12px;
	overflow: hidden;
	box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.08);
}

th {
	background: #3498db;
	color: white;
	text-align: left;
	padding: 12px;
	font-size: 1rem;
	font-weight: 600;
}

td {
	padding: 12px;
	border-bottom: 1px solid #eee;
	font-size: 0.95rem;
}

tr:hover td {
	background: #f9f9f9;
}

/* Action Links inside Table */
td a {
	margin-right: 10px;
	color: #3498db;
	font-weight: 600;
	text-decoration: none;
	transition: color 0.2s ease-in-out;
}

td a:hover {
	color: #e74c3c;
}

/* Responsive */
@media ( max-width : 768px) {
	table {
		width: 100%;
		font-size: 0.9rem;
	}
	td, th {
		padding: 8px;
	}
}
</style>

</head>
<body>
	<div class="container">
		<h1>Tasks</h1>
		<p>
			<a class="btn" href="new">Add New Task</a> <a class="btn"
				href="getall">View All Task</a>
		</p>

		<c:if test="${not empty tasks}">
			<table>
				<thead>
					<tr>
						<th>ID</th>
						<th>Task</th>
						<th>Completed</th>
						<th>Created At</th>
						<th>Actions</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="t" items="${tasks}">
						<tr>
							<td><c:out value="${t.id}" /></td>
							<td><c:out value="${t.taskContent}" /></td>
							<td><%-- <c:choose>
									<c:when test="${t.completionStatus}">Yes</c:when>
									<c:otherwise>No</c:otherwise>
								</c:choose></td> --%>
								<c:out value="${t.completionStatus} "></c:out>
							<td><c:out value="${t.datetime}" /></td>
							<td><a href="<c:url value='delete/${t.id}'/>"
								onclick="return confirm('Delete?')"> Delete </a> <a
								href="<c:url value='edit/${t.id}'/>"> Update </a></td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</c:if>
		<c:if test="${not empty message})">
			<h1><c:out value="${message}">Message</c:out></h1>
		</c:if>
	</div>
</body>
</html>
