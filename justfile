# Justfile

fmt:
    cargo +nightly fmt --all

clippy:
    cargo +nightly clippy --locked --all-targets -- -D warnings

# Check dependencies for advisories, licenses, and sources. Needs network access.
deny:
    cargo deny --locked check

# Check everything in Cargo.lock for advisories. Needs network access.
audit:
    cargo audit --deny warnings

clean:
    git clean -dfx

build:
    cargo build --release

install:
    cargo install --all-features --timings --path .

# Show the next version and its changelog.
release-preview level:
    ./release.sh {{level}}

# Commit, tag, push and publish a release.
release level:
    ./release.sh {{level}} --execute
