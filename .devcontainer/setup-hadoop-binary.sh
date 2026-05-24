#!/usr/bin/env bash

set -eEuo pipefail

HADOOP_VERSION=3.5.0
HADOOP_FILENAME=hadoop-${HADOOP_VERSION}.tar.gz
HADOOP_DOWNLOAD_URL="https://dlcdn.apache.org/hadoop/common/hadoop-${HADOOP_VERSION}/${HADOOP_FILENAME}"
HADOOP_HASH="04ab94496cc00c8b7a28d03f6308eff8d2a4e7f37a9da5e8e086e4d6fc990e7a94d661908f6a6136039536efb362614b8aecdef185b5fb8ed588f0b152c7aa16"

die() {
    echo $@ 1>&2
    exit 1
}

curl -o "${HADOOP_FILENAME}" -L "${HADOOP_DOWNLOAD_URL}"
HASH=$(sha512sum ${HADOOP_FILENAME} | tr -s ' ' | cut -d ' ' -f 1)
if [ "${HASH}" != "${HADOOP_HASH}" ]; then
    die "Hash is not matched"
fi

mkdir -p /usr/local/hadoop
tar xf "${HADOOP_FILENAME}" --strip-components=1 -C /usr/local/hadoop

cat <<"__EOD__" >/etc/ld.so.conf.d/hadoop.conf
/usr/local/hadoop/lib/navive
__EOD__
ldconfig

rm -rf "{$HADOOP_FILENAME}"