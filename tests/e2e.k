import std;
import digest_adler from "..";
fn main() {
    var sum: u32 = 0; assert(digest_adler::rolling_sum("Adler-32", "Wikipedia", sum) == 0 && sum == 0x11e60398);
    assert(digest_adler::rolling_sum("Adler-32", "abc", sum) == 0 && sum == 0x024d0127);
    assert(digest_adler::adler_diagnostic(digest_adler::rolling_sum("bad", "", sum)) == "unsupported algorithm" && sum == 0x024d0127);
    var st = digest_adler::State { .. }; let buf: u8[1024] = [255; 1024]; for i in 65 { digest_adler::update(st, buf); }
    assert(digest_adler::finish(st) == 3099659054);
    assert(digest_adler::rolling_sum("Adler-32", "", sum) == 0 && sum == 1);
    print("E2E OK");
}
