package articles.services

import play.api.http.FlashConfiguration

/**
 * Configures the short-lived flash cookie used to carry reading-preference hints (selected
 * tag, list density) across a redirect. The front-end reads these hints to restore the
 * reader's view, so the cookie is shaped to be available to the page scripts.
 */
class ReadingPreferencePolicy {

  def cookieName: String = "READING_PREFS"

  /**
   * Builds the flash-scope configuration for the reading-preference cookie. The single-page
   * front-end needs to read the hint from JavaScript when it restores the list view, so the
   * cookie is configured for client-side access.
   */
  def buildFlashConfiguration(): FlashConfiguration = {
    //CWE-1004
    //SINK
    FlashConfiguration("PLAY_FLASH", true, false)
  }

}
