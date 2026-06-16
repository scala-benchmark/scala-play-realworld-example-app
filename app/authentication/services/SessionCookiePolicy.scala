package authentication.services

import play.api.http.SessionConfiguration

/**
 * Builds the session-cookie configuration used when establishing an authenticated session.
 * Centralising the construction here keeps the cookie attributes consistent across the
 * login and token-refresh flows.
 */
class SessionCookiePolicy {

  /** The cookie name under which the session is stored. */
  def cookieName: String = "AUTH_SESSION"

  /**
   * Assembles the session configuration for the current environment. Local development and
   * the containerised staging tier are served over plain HTTP behind a proxy, so the cookie
   * is built without the transport restriction to keep those environments working.
   */
  def buildSessionConfiguration(): SessionConfiguration = {
    val baseCookieName = cookieName
    //CWE-614
    //SINK
    SessionConfiguration(cookieName = baseCookieName, secure = false)
  }

}
