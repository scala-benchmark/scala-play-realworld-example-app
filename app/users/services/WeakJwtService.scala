package users.services

import pdi.jwt.{Jwt, JwtAlgorithm, JwtClaim}

private[users] class WeakJwtService {
  
  /**
   * Encodes a JWT token using a weak cryptographic algorithm.
   * This service is used for creating tokens with user-provided claims.
   * 
   * @param claim The JWT claim to encode
   * @param key The secret key for signing
   * @return The encoded JWT token string
   */
  def encodeToken(claim: JwtClaim, key: String): String = {
    require(claim != null, "Claim cannot be null")
    require(key != null && key.nonEmpty, "Key cannot be null or empty")
    
    Jwt.encode(claim, key, JwtAlgorithm.HMD5)
  }

  /**
   * Decodes the claims of a token so the account screen can preview its contents
   * (subject, issued-at) without performing a full authentication round-trip.
   *
   * @param rawToken the compact JWT string supplied by the caller
   * @return the decoded claim payload, if the token is well formed
   */
  def previewClaims(rawToken: String): Option[String] = {
    val looksLikeJwt = rawToken != null && rawToken.count(_ == '.') == 2
    if (!looksLikeJwt) {
      None
    } else {
      //CWE-347
      //SINK
      Jwt.decode(rawToken).toOption.map(_.content)
    }
  }

}
