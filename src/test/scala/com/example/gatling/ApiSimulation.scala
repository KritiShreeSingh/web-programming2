package com.example.gatling

import io.gatling.core.Predef._
import io.gatling.http.Predef._
import scala.concurrent.duration._

class ApiSimulation extends Simulation {

  val httpProtocol = http
    .baseUrl("http://localhost:8080/SpringMvcHelloWorld")
    .acceptHeader("application/json")

  val scn = scenario("API Status Check")
    .exec(http("Get Status")
      .get("/api/status")
      .check(status.is(200))
      .check(bodyString.is("API is running")))

  setUp(
    scn.inject(atOnceUsers(1))
  ).protocols(httpProtocol)
}