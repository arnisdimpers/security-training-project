import io.gatling.core.Predef._
import io.gatling.http.Predef._

class Simulation extends Simulation {

  val httpProtocol = http
    .baseUrl("http://localhost:8080") // Base URL for the application
    .acceptHeader("application/json") // Accept header for JSON responses
    .contentTypeHeader("application/json") // Content type for requests

  val scn = scenario("Basic Simulation") // Define a scenario
    .exec(http("Get Home") // HTTP request to get the home page
      .get("/")
      .check(status.is(200))) // Check that the response status is 200

  setUp(
    scn.inject(atOnceUsers(100)) // Inject 100 users at once
  ).protocols(httpProtocol) // Set the HTTP protocol for the simulation
}