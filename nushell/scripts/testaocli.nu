def testaocli [] {
    cargo clippy
    cargo build -r
    cp target/release/aoc.exe C:/Users/disco/.cargo/bin
}