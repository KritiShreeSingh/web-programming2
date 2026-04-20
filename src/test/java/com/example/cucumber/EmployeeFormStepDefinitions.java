package com.example.cucumber;

import com.fasterxml.jackson.databind.ObjectMapper;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.Before;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

public class EmployeeFormStepDefinitions {

    private static final String BASE_URL = "http://localhost:8080/SpringMvcHelloWorld";
    private static final String TEST_USERNAME = "testuser";
    private static final String TEST_PASSWORD = "testpass123";
    private static final String TEST_EMAIL = "testuser@example.com";

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper();

    private String jwtToken;
    private HttpResponse<String> lastResponse;
    private Map<String, Object> lastResponseBody;
    private Long lastCreatedEmployeeId;

    @Before
    public void setUp() throws IOException, InterruptedException {
        if (jwtToken != null) return;

        // ✅ Step 1: Register user (FIXED endpoint + JSON format)
        String signupPayload = objectMapper.writeValueAsString(
                Map.of(
                        "name", "Test User",
                        "username", TEST_USERNAME,
                        "password", TEST_PASSWORD,
                        "email", TEST_EMAIL
                )
        );

        HttpRequest signupRequest = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/auth/register"))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(signupPayload))
                .build();

        HttpResponse<String> signupResponse =
                httpClient.send(signupRequest, HttpResponse.BodyHandlers.ofString());

        System.out.println("SIGNUP RESPONSE: " + signupResponse.body()); // debug

        // ✅ Step 2: Login to get JWT token
        String loginPayload = objectMapper.writeValueAsString(
                Map.of("username", TEST_USERNAME, "password", TEST_PASSWORD)
        );

        HttpRequest loginRequest = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/auth/login"))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(loginPayload))
                .build();

        HttpResponse<String> loginResponse =
                httpClient.send(loginRequest, HttpResponse.BodyHandlers.ofString());

        System.out.println("LOGIN RESPONSE: " + loginResponse.body()); // debug

        Map<String, Object> loginBody = objectMapper.readValue(
                loginResponse.body(),
                objectMapper.getTypeFactory().constructMapType(Map.class, String.class, Object.class)
        );

        jwtToken = (String) loginBody.get("token");

        if (jwtToken == null) {
            throw new RuntimeException(
                    "Failed to obtain JWT token. Login response: " + loginResponse.body()
            );
        }
    }

    @Given("the employee registration API is available")
    public void theEmployeeRegistrationApiIsAvailable() {
        assertNotNull(jwtToken, "JWT token should be available after setup");
    }

    @When("I fill in the employee form with the following data:")
    public void iFillInTheEmployeeFormWithTheFollowingData(DataTable dataTable)
            throws IOException, InterruptedException {

        Map<String, String> formData = dataTable.asMaps().get(0);

        // Use HashMap (allows empty values)
        java.util.HashMap<String, String> payload = new java.util.HashMap<>();
        payload.put("name", formData.getOrDefault("name", ""));
        payload.put("email", formData.getOrDefault("email", ""));
        payload.put("contactNumber", formData.getOrDefault("contactNumber", ""));
        payload.put("position", formData.getOrDefault("position", ""));

        String jsonPayload = objectMapper.writeValueAsString(payload);

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/employees"))
                .header("Content-Type", "application/json")
                .header("Authorization", "Bearer " + jwtToken)
                .POST(HttpRequest.BodyPublishers.ofString(jsonPayload))
                .build();

        lastResponse = httpClient.send(request, HttpResponse.BodyHandlers.ofString());

        System.out.println("EMPLOYEE RESPONSE: " + lastResponse.body()); // debug

        lastResponseBody = objectMapper.readValue(
                lastResponse.body(),
                objectMapper.getTypeFactory().constructMapType(Map.class, String.class, Object.class)
        );

        if ("success".equals(lastResponseBody.get("status")) && lastResponseBody.containsKey("employee")) {
            @SuppressWarnings("unchecked")
            Map<String, Object> employee = (Map<String, Object>) lastResponseBody.get("employee");
            if (employee.containsKey("id")) {
                Object idObj = employee.get("id");
                if (idObj instanceof Integer) {
                    lastCreatedEmployeeId = ((Integer) idObj).longValue();
                } else if (idObj instanceof Long) {
                    lastCreatedEmployeeId = (Long) idObj;
                }
            }
        }
    }

    @Then("the employee should be registered successfully")
    public void theEmployeeShouldBeRegisteredSuccessfully() {
        assertEquals(200, lastResponse.statusCode(),
                "Expected HTTP 200 OK but got " + lastResponse.statusCode() +
                        ". Body: " + lastResponse.body());

        assertEquals("success", lastResponseBody.get("status"));
    }

    @Then("the registration should fail with validation errors")
    public void theRegistrationShouldFailWithValidationErrors() {
        assertEquals(400, lastResponse.statusCode(),
                "Expected HTTP 400 Bad Request but got " + lastResponse.statusCode());

        assertEquals("error", lastResponseBody.get("status"));
    }

    @And("the response should contain the employee name {string}")
    public void theResponseShouldContainTheEmployeeName(String expectedName) {
        @SuppressWarnings("unchecked")
        Map<String, Object> employee = (Map<String, Object>) lastResponseBody.get("employee");

        assertNotNull(employee, "Response should contain an 'employee' object");
        assertEquals(expectedName, employee.get("name"));
    }

    @And("the error response should contain a message for field {string}")
    public void theErrorResponseShouldContainAMessageForField(String fieldName) {
        @SuppressWarnings("unchecked")
        Map<String, String> errors = (Map<String, String>) lastResponseBody.get("errors");

        assertNotNull(errors, "Response should contain an 'errors' map");
        assertTrue(errors.containsKey(fieldName),
                "Errors should include field '" + fieldName + "', but got: " + errors.keySet());
    }

    @Given("an employee exists with the following data:")
    public void anEmployeeExistsWithTheFollowingData(DataTable dataTable) throws IOException, InterruptedException {
        iFillInTheEmployeeFormWithTheFollowingData(dataTable);
        theEmployeeShouldBeRegisteredSuccessfully();
        assertNotNull(lastCreatedEmployeeId, "Employee ID should be captured");
    }

    @When("I update the employee with the following data:")
    public void iUpdateTheEmployeeWithTheFollowingData(DataTable dataTable) throws IOException, InterruptedException {
        Map<String, String> formData = dataTable.asMaps().get(0);
        String jsonPayload = objectMapper.writeValueAsString(formData);

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/employees/" + lastCreatedEmployeeId))
                .header("Content-Type", "application/json")
                .header("Authorization", "Bearer " + jwtToken)
                .PUT(HttpRequest.BodyPublishers.ofString(jsonPayload))
                .build();

        lastResponse = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
        lastResponseBody = objectMapper.readValue(
                lastResponse.body(),
                objectMapper.getTypeFactory().constructMapType(Map.class, String.class, Object.class)
        );
    }

    @Then("the employee should be updated successfully")
    public void theEmployeeShouldBeUpdatedSuccessfully() {
        assertEquals(200, lastResponse.statusCode(), "Expected 200 OK but got " + lastResponse.statusCode());
        assertEquals("success", lastResponseBody.get("status"));
    }

    @When("I delete the employee")
    public void iDeleteTheEmployee() throws IOException, InterruptedException {
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/employees/" + lastCreatedEmployeeId))
                .header("Authorization", "Bearer " + jwtToken)
                .DELETE()
                .build();

        lastResponse = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
        lastResponseBody = objectMapper.readValue(
                lastResponse.body(),
                objectMapper.getTypeFactory().constructMapType(Map.class, String.class, Object.class)
        );
    }

    @Then("the employee should be deleted successfully")
    public void theEmployeeShouldBeDeletedSuccessfully() {
        assertEquals(200, lastResponse.statusCode(), "Expected 200 OK but got " + lastResponse.statusCode());
        assertEquals("success", lastResponseBody.get("status"));
    }

    @And("I should not be able to find the employee by ID")
    public void iShouldNotBeAbleToFindTheEmployeeByID() throws IOException, InterruptedException {
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/employees/" + lastCreatedEmployeeId))
                .header("Authorization", "Bearer " + jwtToken)
                .GET()
                .build();

        HttpResponse<String> response = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
        assertEquals(404, response.statusCode(), "Expected 404 Not Found for deleted employee");
    }
}