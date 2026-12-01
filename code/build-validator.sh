set -Eeuo pipefail
base=/p4tv-table2
execdir=$base/src/P4LTL-Validator
export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
export LD_LIBRARY_PATH="$JAVA_HOME/lib/jli:$JAVA_HOME/lib:$JAVA_HOME/lib/server"
export JAVA_TOOL_OPTIONS=-XX:ActiveProcessorCount=8
export PATH="$JAVA_HOME/bin:$base/tools/apache-maven-3.9.11/bin:$PATH"
export MAVEN_OPTS="-Xmx5g -Dmaven.repo.local=$base/cache/m2"
for attempt in $(seq 1 120); do
  [[ -f "$execdir/.source-revision" && -x "$base/tools/apache-maven-3.9.11/bin/mvn" ]] && break
  sleep 5
done
javac -version
mvn -version
cd "$execdir/trunk/source/BA_MavenParentUltimate"
mvn -B -e -T 3 install -Pmaterialize -DskipTests -Dmaven.gitcommitid.skip=true
cd "$execdir/releaseScripts/default"
bash makeP4LTL.sh linux
