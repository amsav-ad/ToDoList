<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html>

	<head>
		<meta charset="UTF-8">
		<title>Welcome | To-Do App</title>

		<!-- Bootstrap -->
		<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

		<!-- Google Fonts -->
		<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap"
			rel="stylesheet">

		<style>
			* {
				margin: 0;
				padding: 0;
				box-sizing: border-box;
				font-family: 'Outfit', sans-serif;
			}

			body {
				height: 100vh;
				background: linear-gradient(135deg, #7c3aed, #5b21b6);
				display: flex;
				justify-content: center;
				align-items: center;
				padding: 20px;
			}

			.welcome-card {
				background: white;
				padding: 50px 40px;
				border-radius: 25px;
				text-align: center;
				max-width: 500px;
				width: 100%;
				box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
				animation: fadeIn 1s ease;
			}

			.welcome-card h1 {
				font-size: 42px;
				font-weight: 700;
				color: #5b21b6;
				margin-bottom: 15px;
			}

			.welcome-card p {
				color: #666;
				font-size: 17px;
				margin-bottom: 35px;
			}

			.btn-custom {
				padding: 12px 30px;
				border-radius: 12px;
				font-size: 16px;
				font-weight: 500;
				text-decoration: none;
				transition: 0.3s ease;
			}

			.login-btn {
				background: #7c3aed;
				color: white;
				border: none;
			}

			.login-btn:hover {
				background: #5b21b6;
				transform: translateY(-2px);
			}

			.register-btn {
				border: 2px solid #7c3aed;
				color: #7c3aed;
				background: transparent;
			}

			.register-btn:hover {
				background: #7c3aed;
				color: white;
				transform: translateY(-2px);
			}

			.button-group {
				display: flex;
				justify-content: center;
				gap: 15px;
				flex-wrap: wrap;
			}

			@keyframes fadeIn {
				from {
					opacity: 0;
					transform: translateY(20px);
				}

				to {
					opacity: 1;
					transform: translateY(0);
				}
			}

			@media (max-width : 576px) {
				.welcome-card {
					padding: 40px 25px;
				}

				.welcome-card h1 {
					font-size: 32px;
				}
			}
		</style>

	</head>

	<body>

		<div class="welcome-card">

			<h1>TaskFlow</h1>

			<p>
				Organize your daily tasks, manage productivity, and stay focused
				every day.
			</p>

			<div class="button-group">

				<a href="/todolist/loginpage" class="btn btn-custom login-btn">Login</a>

				<a href="/todolist/registerpage" class="btn btn-custom register-btn">Register</a>

			</div>

		</div>

	</body>

	</html>