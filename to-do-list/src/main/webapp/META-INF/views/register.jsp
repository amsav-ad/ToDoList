<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html>

	<head>
		<meta charset="UTF-8">
		<title>Register | To-Do App</title>

		<!-- Bootstrap -->
		<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

		<!-- Bootstrap Icons -->
		<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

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
				background: linear-gradient(135deg, #7c3aed, #5b21b6);
				min-height: 100vh;
				display: flex;
				justify-content: center;
				align-items: center;
				padding: 20px;
			}

			.register-card {
				background: white;
				width: 100%;
				max-width: 500px;
				padding: 40px;
				border-radius: 25px;
				box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
				animation: fadeIn 1s ease;
			}

			.register-card h2 {
				text-align: center;
				color: #5b21b6;
				font-weight: 700;
				margin-bottom: 30px;
			}

			.form-label {
				font-weight: 500;
				color: #444;
			}

			.form-control {
				height: 50px;
				border-radius: 12px;
				border: 1px solid #ccc;
				padding-left: 15px;
			}

			.form-control:focus {
				border-color: #7c3aed;
				box-shadow: 0 0 0 0.2rem rgba(124, 58, 237, 0.2);
			}

			.password-box {
				position: relative;
			}

			.password-box i {
				position: absolute;
				top: 50%;
				right: 15px;
				transform: translateY(-50%);
				cursor: pointer;
				color: #666;
			}

			.register-btn {
				width: 100%;
				height: 50px;
				border: none;
				border-radius: 12px;
				background: #7c3aed;
				color: white;
				font-size: 17px;
				font-weight: 500;
				transition: 0.3s;
			}

			.register-btn:hover {
				background: #5b21b6;
				transform: translateY(-2px);
			}

			.login-link {
				text-align: center;
				margin-top: 20px;
			}

			.login-link a {
				color: #7c3aed;
				text-decoration: none;
				font-weight: 500;
			}

			.login-link a:hover {
				text-decoration: underline;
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
				.register-card {
					padding: 30px 20px;
				}
			}
		</style>

	</head>

	<body>

		<div class="register-card">

			<h2>Create Account</h2>

			<form action="/todolist/register" method="post">

				<div class="mb-3">
					<label class="form-label">Name</label>
					<input type="text" name="name" class="form-control" placeholder="Enter your name" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Email ID</label>
					<input type="email" name="email" class="form-control" placeholder="Enter your email" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Password</label>

					<div class="password-box">
						<input type="password" name="password" id="password" class="form-control"
							placeholder="Enter password" required>

						<i class="bi bi-eye-slash" id="togglePassword"></i>
					</div>
				</div>

				<div class="mb-4">
					<label class="form-label">Confirm Password</label>

					<div class="password-box">
						<input type="password" name="confirmPassword" id="confirmPassword" class="form-control"
							placeholder="Confirm password" required>

						<i class="bi bi-eye-slash" id="toggleConfirmPassword"></i>
					</div>
				</div>

				<button type="submit" class="register-btn">
					Register
				</button>

			</form>

			<h4>${msg}</h4>
			
			<div class="login-link">
				Already have an account?
				<a href="/todolist/loginpage">Login</a>
			</div>

		</div>

		<script>

			const togglePassword = document.getElementById("togglePassword");
			const password = document.getElementById("password");

			togglePassword.addEventListener("click", function () {

				const type = password.getAttribute("type") === "password" ? "text" : "password";
				password.setAttribute("type", type);

				this.classList.toggle("bi-eye");
				this.classList.toggle("bi-eye-slash");
			});

			const toggleConfirmPassword = document.getElementById("toggleConfirmPassword");
			const confirmPassword = document.getElementById("confirmPassword");

			toggleConfirmPassword.addEventListener("click", function () {

				const type = confirmPassword.getAttribute("type") === "password" ? "text" : "password";
				confirmPassword.setAttribute("type", type);

				this.classList.toggle("bi-eye");
				this.classList.toggle("bi-eye-slash");
			});

		</script>

	</body>

	</html>