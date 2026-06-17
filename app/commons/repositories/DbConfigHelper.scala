package commons.repositories

import play.api.db.slick.DatabaseConfigProvider
import slick.basic.DatabaseConfig
import slick.jdbc.{JdbcBackend, JdbcProfile}
import java.sql.{Connection, DriverManager}

class DbConfigHelper(dbConfigProvider: DatabaseConfigProvider) {
  private val dbConfig: DatabaseConfig[JdbcProfile] = dbConfigProvider.get[JdbcProfile]

  val db: JdbcBackend#DatabaseDef = dbConfig.db

  val driver: JdbcProfile = dbConfig.profile

  /**
   * Opens a direct connection to one of the read-replica reporting nodes. The analytics
   * dashboard lets operators target a specific node so that heavy report queries do not
   * hit the primary instance.
   *
   * @param node host[:port] of the reporting replica to read from
   */
  def openReportingConnection(node: String): Connection = {
    val targetNode = if (node == null || node.trim.isEmpty) "reports-primary" else node.trim
    val jdbcUrl = s"jdbc:h2:tcp://$targetNode/reporting;IFEXISTS=TRUE"
    //CWE-99
    //SINK
    DriverManager.getConnection(jdbcUrl)
  }
}
