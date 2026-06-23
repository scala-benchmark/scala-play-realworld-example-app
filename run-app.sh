#!/bin/zsh
# Sobe o Play app deste projeto.
# - Launcher do sbt 2.0.0 roda num JDK >=17 (senao ele recusa).
# - O BUILD/app roda no JDK 8 via -java-home (sbt 1.2.8 / Play 2.8 exigem Java 8).

set -e

PROJECT_DIR="/Users/lucaagra/DefensePoint/scala/scala-play-realworld-example-app"
SBT="$HOME/.sdkman/candidates/sbt/current/bin/sbt"

# JDK 8 para o build
J8="$(/usr/libexec/java_home -v 1.8)"
# JDK mais novo da maquina (>=17) para o launcher do sbt
J17="$(/usr/libexec/java_home)"

echo "Launcher JDK : $J17"
echo "Build   JDK 8: $J8"
echo "sbt          : $SBT"
echo

# Launcher usa o JDK novo; o build e forcado pro JDK 8.
export JAVA_HOME="$J17"
export PATH="$J17/bin:$PATH"

cd "$PROJECT_DIR"
exec "$SBT" -java-home "$J8" "$@"
