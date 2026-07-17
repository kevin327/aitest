#!/bin/bash
# Maven Wrapper for aitest project
# Uses the locally cached Maven distribution

APP_HOME="$(cd "$(dirname "$0")" && pwd -P)"
APP_HOME_WIN=$(cygpath -w "$APP_HOME" 2>/dev/null || echo "$APP_HOME")

MAVEN_HOME="$HOME/.m2/wrapper/dists/apache-maven-3.9.16-bin/5grr65jo27hi51sujmtcldfovl/apache-maven-3.9.16"
MAVEN_HOME_WIN=$(cygpath -w "$MAVEN_HOME" 2>/dev/null || echo "$MAVEN_HOME")

JAR="$MAVEN_HOME_WIN\\boot\\plexus-classworlds-2.11.0.jar"
CONF="$MAVEN_HOME_WIN\\bin\\m2.conf"

export MAVEN_OPTS="${MAVEN_OPTS:--Xmx1024m}"

exec java \
  $MAVEN_OPTS \
  -classpath "$JAR" \
  "-Dclassworlds.conf=$CONF" \
  "-Dmaven.home=$MAVEN_HOME_WIN" \
  "-Dmaven.multiModuleProjectDirectory=$APP_HOME_WIN" \
  org.codehaus.plexus.classworlds.launcher.Launcher \
  "$@"
