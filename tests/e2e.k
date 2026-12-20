import std;
import test_tap from "..";

fn main() {
    var tap = test_tap::TapStream { planned: 2, .. };
    let t1 = test_tap::emit_test(tap, true, false, "parse");
    assert(t1.ok && t1.test_num == 1 && t1.line[..] == "ok 1 - parse");
    let t2 = test_tap::emit_test(tap, false, true, "net");
    assert(t2.ok && t2.test_num == 2 && t2.line[..] == "ok 2 - net # SKIP" && tap.failed == 0);

    let over = test_tap::emit_test(tap, true, false, "extra");
    assert(!over.ok && over.rc == 2);
    assert(test_tap::tap_diagnostic(over.rc) == "tap_plan_exceeded");
    assert(test_tap::tap_diagnostic(99) == "unknown_error");
    let e1 = test_tap::emit_test(tap, true, false, "");
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
