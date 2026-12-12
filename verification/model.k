import std;
import digest_adler from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for n in 1..17 { for old in [0, 1, 255] { for next in [0, 128, 255] { for valid in [true, false] {
        var src = str(""); src.push(old as u8); for j in 1..n { src.push((j * 13) as u8); } src.push(next as u8);
        var a: u32 = 0; var b: u32 = 0; var current: u32 = 0;
        digest_adler::rolling_sum("Adler-32", src[0..n], current);
        digest_adler::rolling_sum("Adler-32", src[1..n], a); digest_adler::rolling_sum("Adler-32", src[n..], b);
        var out: u32 = 7; var joined: u32 = 9; let rc = digest_adler::slide(current, if valid { n } else { 0 }, old as u8, next as u8, out);
        let status = digest_adler::combine(a, b, if valid { 1 } else { -1 }, joined);
        var lo = 1; var hi = n; for j in n { lo += src[j + 1]; hi += (n - j) * src[j + 1]; }
        let want = (((hi % 65521) << 16) | (lo % 65521)) as u32;
        let ok = if valid { out == want && joined == want && status == 0 } else { out == 7 && joined == 9 && rc == 2 && status == 2 };
        law(k, valid, rc == 0, ok); k += 1;
    } } } }
}
