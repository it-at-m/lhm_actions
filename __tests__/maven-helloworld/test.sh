#!/bin/bash

releaseVersion(){
  if [ -z "$RELEASE_VERSION" ]; then RELEASE="${MVN_VERSION/-SNAPSHOT/""}"; else RELEASE=$RELEASE_VERSION; fi
  major="${RELEASE%%.*}"
  rest="${RELEASE#*.}"
  minor="${rest%%.*}"
  patch="${rest#*.}"
  if [ -z "$RELEASE_METHOD" ]; then RELEASE_METHOD="patch"; fi
  case $RELEASE_METHOD in
  major)
    if [[ $minor != 0 || $patch != 0 ]]; then
    ((major++))
    minor=0
    patch=0
    fi
    ;;
  minor)
    if [[ $patch != 0 ]]; then
    ((minor++))
    patch=0
    fi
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
  if [ -z "$DEVELOPMENT_VERSION" ]; then
    ((patch++))
    DEVELOPMENT_VERSION="$major"."$minor"."$patch"-SNAPSHOT
  fi

}

#export RELEASE_VERSION=2.0.0;
export RELEASE_METHOD=major
export MVN_VERSION=1.0.0-SNAPSHOT

RELEASE=${MVN_VERSION/-SNAPSHOT/}
echo "release from MVN_VERSION/-SNAPSHOT/: $RELEASE"
echo "release from RELEASE_VERSION: $RELEASE_VERSION"
echo "RELEASE_METHOD: $RELEASE_METHOD"
releaseVersion
echo "release after releaseVersion: $RELEASE"
nextVersion
echo "DEVELOPMENT_VERSION: $DEVELOPMENT_VERSION"

