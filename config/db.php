<?php
// Database configuration for XAMPP default setup
$host = "localhost";
$username = "root";
$password = ""; // Default XAMPP password is empty
$database = "eventflow";

// Create MySQLi connection
$conn = new mysqli($host, $username, $password, $database);

// Check connection
if ($conn->connect_error) {
    die("Database connection failed: " . $conn->connect_error);
}

// Set charset to UTF-8 so symbols and special characters display cleanly
$conn->set_charset("utf8mb4");
?>
