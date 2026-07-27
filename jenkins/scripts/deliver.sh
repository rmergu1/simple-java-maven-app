#!/usr/bin/env bash

echo 'The following Maven command installs your Maven-built Java application'
echo 'into the local Maven repository, which will ultimately be stored in'
echo 'Jenkins''s local Maven repository (and the "maven-repository" Docker data'
echo 'volume).'
set -x
mvn jar:jar install:install help:evaluate -Dexpression=project.name
set +x

echo 'The following complex command extracts the value of the <name/> element'
echo 'within <project/> of your Java/Maven project''s "pom.xml" file.'
set -x
set -euo pipefail
NAME="$(mvn -q help:evaluate -Dexpression=project.name -DforceStdout)"
VERSION="$(mvn -q help:evaluate -Dexpression=project.version -DforceStdout)"
set -x
java -jar target/${NAME}-${VERSION}.jar
