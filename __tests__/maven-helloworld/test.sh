#!/bin/bash

releaseVersion(){
  if [ -z "$RELEASE_VERSION" ]; then RELEASE="${MVN_VERSION/-SNAPSHOT/""}"; else RELEASE=$RELEASE_VERSION; fi
  IFS="." read -r major minor patch <<< "$RELEASE"
  if [ -z "$RELEASE_METHOD" ]; then RELEASE_METHOD="patch"; fi
  case $RELEASE_METHOD in
  major)
    ((major++))
    minor=0
    patch=0
    ;;
  minor)
    ((minor++))
    patch=0
    ;;
  patch)
    ;;
  * )
    echo "unknown RELEASE_METHOD: $RELEASE_METHOD"
    exit 1
  esac
  RELEASE=$major.$minor.$patch
#  echo FINAL_RELEASE_VERSION=$RELEASE >> $GITHUB_OUTPUT
}

nextVersion(){
  if [[ -z "$DEVELOPMENT_VERSION" ]]; then
    ((patch++))
    DEVELOPMENT_VERSION="$major"."$minor"."$patch"-SNAPSHOT
  fi

}

#export RELEASE_VERSION=2.0.0;
#export RELEASE_METHOD=patch
export MVN_VERSION=1.2.3-SNAPSHOT

RELEASE=${MVN_VERSION/-SNAPSHOT/}
echo "release from MVN_VERSION/-SNAPSHOT/: $RELEASE"
echo "release from RELEASE_VERSION: $RELEASE_VERSION"
echo "RELEASE_METHOD: $RELEASE_METHOD"
releaseVersion
echo "release after releaseVersion: $RELEASE"
nextVersion
echo "DEVELOPMENT_VERSION: $DEVELOPMENT_VERSION"

