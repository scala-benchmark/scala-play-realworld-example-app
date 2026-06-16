
package articles.models

import play.api.libs.json._

case class RenderDirective(processor: String, theme: Option[String] = None)

object RenderDirective {
  implicit val renderDirectiveFormat: Format[RenderDirective] = Json.format[RenderDirective]
}

case class RenderDirectiveWrapper(directive: RenderDirective)

object RenderDirectiveWrapper {
  implicit val renderDirectiveWrapperFormat: Format[RenderDirectiveWrapper] = Json.format[RenderDirectiveWrapper]
}
