<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!doctype html>
<html>
<head>
<meta charset="utf-8" />
<title>Update Task</title>

<style>
/* General page layout */
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: #f4f6f8;
    color: #2c3e50;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    margin: 0;
    background-image: url('https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80');
    background-size: cover;
    background-repeat: no-repeat;
}

.container {
    display: flex;
    flex-direction: column;
    background: #ffffff;
    padding: 25px 30px;
    border-radius: 12px;
    box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.08);
    width: 100%;
    max-width: 500px;
}

/* Form container card */
form {
    background: white;
    padding: 3rem;
    border-radius: 12px;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
    width: 100%;
    max-width: 400px;
    
}

h1 {
    text-align: center;
    margin-bottom: 25px;
    font-size: 1.8rem;
    color: #34495e;
}

label {
    font-weight: 600;
    display: block;
    margin-bottom: 8px;
    color: #2c3e50;
}

textarea {
    width: 100%;
    min-height: 120px;
    padding: 12px;
    border: 1px solid #ccc;
    border-radius: 8px;
    font-size: 1rem;
    resize: vertical;
    transition: border-color 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
}

textarea:focus {
    border-color: #3498db;
    outline: none;
    box-shadow: 0 0 5px rgba(52, 152, 219, 0.4);
}

/* Dropdown styling */
select {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 8px;
    font-size: 1rem;
    margin-top: 5px;
    transition: border-color 0.3s ease-in-out;
}

select:focus {
    border-color: #3498db;
    outline: none;
    box-shadow: 0 0 5px rgba(52, 152, 219, 0.3);
}

/* Submit button */
button {
    background: #3498db;
    color: white;
    border: none;
    padding: 12px 20px;
    font-size: 1rem;
    font-weight: bold;
    border-radius: 8px;
    cursor: pointer;
    width: 100%;
    margin-top: 15px;
    transition: background 0.3s ease-in-out, transform 0.1s ease-in-out;
}

button:hover {
    background: #2980b9;
    transform: scale(1.02);
}

/* Responsive adjustments */
@media (max-width: 600px) {
    form {
        padding: 20px;
    }
    h1 {
        font-size: 1.5rem;
    }
}
</style>

</head>
<body>
    <div class="container">
        <h1>Update Task</h1>

        <form action="${pageContext.request.contextPath}/edit/update/${tasks.id}" method="post">
            <div>
                <label for="taskContent">Task description</label>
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

            <button type="submit">Update Task</button>
        </form>
    </div>
</body>
</html>
