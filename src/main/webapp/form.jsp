<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!doctype html>
<html>
<head>
<meta charset="utf-8" />
<title>Create Task</title>
<style>
/* 🌐 Global Styling */
body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background: #f5f7fa;
	color: #333;
	margin: 0;
	padding: 0;
	display: flex;
	justify-content: center;
	align-items: center;
	min-height: 100vh;
	background-image: url('https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=1470&q=80');
	background-size: cover;
	background-position: center;
	background-repeat: no-repeat;
	backdrop-filter: blur(4px);
}

/* 🏷 Container */
.container {
	background: rgba(255, 255, 255, 0.92);
	padding: 30px;
	border-radius: 16px;
	box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.15);
	width: 100%;
	max-width: 450px;
	animation: fadeIn 0.5s ease-in-out;
}

/* ✨ Heading */
h1 {
	text-align: center;
	margin-bottom: 20px;
	color: #2c3e50;
	font-size: 1.8rem;
	font-weight: 700;
}

/* 📝 Form */
form {
	display: flex;
	flex-direction: column;
	gap: 15px;
	padding: 2rem;
}

/* 🏷 Labels */
label {
	font-weight: 600;
	color: #2c3e50;
	display: block;
	margin-bottom: 5px;
}

/* ✏️ Textarea */
textarea {
	width: 100%;
	min-height: 120px;
	padding: 12px;
	border: 1px solid #ccc;
	border-radius: 10px;
	font-size: 1rem;
	resize: vertical;
	transition: border 0.2s ease, box-shadow 0.2s ease;
}

textarea:focus {
	border-color: #3498db;
	box-shadow: 0 0 6px rgba(52, 152, 219, 0.4);
	outline: none;
}

/* 📋 Dropdown */
select {
	width: 100%;
	padding: 10px;
	border: 1px solid #ccc;
	border-radius: 10px;
	font-size: 1rem;
	transition: border 0.2s ease, box-shadow 0.2s ease;
}

select:focus {
	border-color: #3498db;
	box-shadow: 0 0 6px rgba(52, 152, 219, 0.4);
	outline: none;
}

/* 🎨 Buttons */
button {
	background: #3498db;
	color: white;
	border: none;
	padding: 12px;
	border-radius: 10px;
	font-size: 1rem;
	font-weight: 600;
	cursor: pointer;
	transition: background 0.3s ease, transform 0.1s ease;
}

button:hover {
	background: #2980b9;
	transform: scale(1.02);
}

a {
	background: #3498db;
	color: white;
	border: none;
	padding: 12px;
	border-radius: 10px;
	font-size: 1rem;
	font-weight: 600;
	cursor: pointer;
	transition: background 0.3s ease, transform 0.1s ease;
	text-decoration: none;
}

a:hover {
	background: #2980b9;
	transform: scale(1.02);
}


/* 📱 Responsive Design */
@media (max-width: 768px) {
	.container {
		padding: 20px;
		width: 90%;
	}

	h1 {
		font-size: 1.5rem;
	}

	textarea, select {
		font-size: 0.95rem;
	}
}

/* Small devices */
@media (max-width: 480px) {
	.container {
		padding: 15px;
		border-radius: 12px;
	}

	h1 {
		font-size: 1.3rem;
	}

	button {
		font-size: 0.9rem;
		padding: 10px;
	}
}

/* 🎬 Animations */
@keyframes fadeIn {
	from { opacity: 0; transform: translateY(20px); }
	to { opacity: 1; transform: translateY(0); }
}
</style>
</head>
<body>
	<div class="container">
	
		<h1>Create Task</h1>

		<form action="save" method="post">
			<div>
				<label for="taskContent">Task Description</label>
				<textarea id="taskContent" name="taskContent" required>${tasks.taskContent}</textarea>
			</div>

			<div>
				<label for="completionStatus">Completion Status</label>
				<select id="completionStatus" name="completionStatus">
					<option>
					<option value="Completed">Complete</option>
					<option value="On Going">On Going</option>
					<option value="Not Completed">Not Completed</option>
				</select>
			</div>

			<div style="display:flex;justify-content:space-between;align-items:center;">
				<button type="submit">💾 Save Task</button>
				<a class="cancel-btn" href="getall">❌ Cancel</a>
			</div>
		</form>
	</div>
</body>
</html>
