package users.services

import com.auth0.jwt.JWT
import com.auth0.jwt.algorithms.Algorithm
import com.auth0.jwt.interfaces.DecodedJWT

/**
 * Authenticates inbound service-to-service / webhook callbacks that carry a short-lived
 * bearer token. These callbacks originate from trusted integration partners, so the token
 * is treated as an identity assertion for the calling service.
 */
private[users] class WebhookAuthenticator {

  /** Resolves the calling service identity from a verified token, falling back to "anonymous". */
  def resolveServiceIdentity(rawToken: String): String = {
    verifyServiceToken(rawToken)
      .map(extractIssuer)
      .getOrElse("anonymous")
  }

  private def extractIssuer(decoded: DecodedJWT): String =
    Option(decoded.getIssuer).getOrElse("unknown")

  /** Verifies the bearer token presented by an inbound integration callback. */
  def verifyServiceToken(rawToken: String): Option[DecodedJWT] = {
    if (rawToken == null || rawToken.isEmpty) {
      None
    } else {
      //CWE-287
      //SINK
      val verifier = JWT.require(Algorithm.none()).build()
      Some(verifier.verify(rawToken))
    }
  }

}
