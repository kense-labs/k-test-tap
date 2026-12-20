import std;
import test_tap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for em in 0..3 {
        for p_i in 0..2 {
            for s_i in 0..2 {
                for di in 0..2 {
                    var tap = test_tap::TapStream { planned: 2, emitted: em, failed: 0 };
                    let desc = if di == 0 { "" } else { "case" };
                    let exp = di == 1 && em < 2;
                    let r = test_tap::emit_test(tap, p_i == 1, s_i == 1, desc);
                    let want_fail = if exp && p_i == 0 && s_i == 0 { 1 } else { 0 };
                    let post = if exp {
                        r.rc == 0 && r.test_num == em + 1 && tap.emitted == em + 1 && tap.failed == want_fail
                    } else {
                        r.rc > 0 && tap.emitted == em
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
