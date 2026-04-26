Feature: API Status
  Scenario: Check API is running
    When I call the status endpoint
    Then I should get "API is running"