package com.example.cucumber;

import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.springframework.web.client.RestTemplate;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class StepDefinitions {

    private String response;

    @When("I call the status endpoint")
    public void iCallTheStatusEndpoint() {
        RestTemplate restTemplate = new RestTemplate();
        response = restTemplate.getForObject("http://localhost:8080/SpringMvcHelloWorld/api/status", String.class);
    }

    @Then("I should get {string}")
    public void iShouldGet(String expected) {
        assertEquals(expected, response);
    }
}