# Postman API Testing Guide - Employee Management

This guide explains how to test the Employee CRUD operations in Postman.

## 1. Authentication (JWT)

All `/api/employees` endpoints require a JWT token.

### Step 1: Register a User
- **URL**: `POST http://localhost:8080/SpringMvcHelloWorld/api/auth/register`
- **Body** (JSON):
  ```json
  {
      "name": "Postman User",
      "username": "postman",
      "password": "password123",
      "email": "postman@example.com"
  }
  ```

### Step 2: Login to get Token
- **URL**: `POST http://localhost:8080/SpringMvcHelloWorld/api/auth/login`
- **Body** (JSON):
  ```json
  {
      "username": "postman",
      "password": "password123"
  }
  ```
- **Copy the `token`** from the response.

### Step 3: Configure Authorization in Postman
- In Postman, go to the **Auth** tab of your request.
- Select **Type**: `Bearer Token`.
- Paste the token into the **Token** field.

---

## 2. CRUD Operations

### Create Employee (Add)
- **URL**: `POST http://localhost:8080/SpringMvcHelloWorld/api/employees`
- **Body** (JSON):
  ```json
  {
      "name": "John Doe",
      "email": "john@example.com",
      "contactNumber": "1234567890",
      "position": "Developer"
  }
  ```

### List All Employees
- **URL**: `GET http://localhost:8080/SpringMvcHelloWorld/api/employees`

### Get Employee by ID
- **URL**: `GET http://localhost:8080/SpringMvcHelloWorld/api/employees/{id}`
- Replace `{id}` with the ID from the "Create" response.

### Update Employee
- **URL**: `PUT http://localhost:8080/SpringMvcHelloWorld/api/employees/{id}`
- **Body** (JSON):
  ```json
  {
      "name": "John Updated",
      "email": "john.updated@example.com",
      "contactNumber": "0987654321",
      "position": "Senior Developer"
  }
  ```

### Delete Employee
- **URL**: `DELETE http://localhost:8080/SpringMvcHelloWorld/api/employees/{id}`
