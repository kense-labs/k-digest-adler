namespace digest_adler;
import std;
struct State { a: i64 = 1, b: i64 = 0 }
fn adler_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "unsupported algorithm"; } return "invalid length or checksum"; }
fn update(st: State&, s: const u8[:]) {
    for c in s { st.a = (st.a + c) % 65521; st.b = (st.b + st.a) % 65521; }
}
fn finish(st: const State&) -> u32 { return ((st.b << 16) | st.a) as u32; }
fn valid(value: u32) -> bool { return (value & 65535) < 65521 && (value >> 16) < 65521; }
fn rolling_sum(algorithm: const u8[:], s: const u8[:], out: u32&) -> i64 {
    if algorithm != "Adler-32" { return 1; } var st = State { .. }; update(st, s); out = finish(st); return 0;
}
fn combine(left: u32, right: u32, right_size: i64, out: u32&) -> i64 {
    if right_size < 0 || !valid(left) || !valid(right) || (right_size == 0 && right != 1) { return 2; }
    let x = (left & 65535) as i64; let y = (right & 65535) as i64;
    let a = (x + y + 65520) % 65521;
    let b = ((left >> 16) as i64 + (right >> 16) + (right_size % 65521) * (x + 65520)) % 65521;
    out = ((b << 16) | a) as u32; return 0;
}
fn slide(current: u32, size: i64, old: u8, next: u8, out: u32&) -> i64 {
    if size <= 0 || !valid(current) { return 2; }
    let a = ((current & 65535) as i64 + 65521 - old + next) % 65521;
    let b = ((current >> 16) as i64 + 65521 * 256 - (size % 65521) * old + a - 1) % 65521;
    out = ((b << 16) | a) as u32; return 0;
}
