#!/bin/sh
# publish-feeds, as a step: build crates/publish in the tree the run materialized, derive
# the feeds from the .yidam/corpus/ it was handed, and give yidam what it wrote.
#
# publish-feeds reads and writes under one --root, and a run collects only what lands
# under $YIDAM_OUT, so the feeds are written in place and then copied across. cargo is
# started inside crates/ so that rustup reads crates/rust-toolchain.toml there.
set -eu
(cd crates && cargo run --quiet --locked -p publish --bin publish-feeds -- --root ..)
mkdir -p "$YIDAM_OUT/web/src"
cp -R web/src/feeds "$YIDAM_OUT/web/src/feeds"
