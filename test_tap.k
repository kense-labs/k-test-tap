namespace test_tap;

import std;
import .internal.test_tap_core;

struct TapStream {
    planned: i64 = 4,
    emitted: i64 = 0,
    failed:  i64 = 0,
}

struct TapLine {
    ok:       bool      = false,
    rc:       i64       = 0,
    test_num: i64       = 0,
    line:     u8[..127] = "",
}

fn tap_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_tap_plan_or_desc"; }
    if rc == 2 { return "tap_plan_exceeded"; }
    return "unknown_error";
}

fn emit_test(tap: TapStream&, passed: bool, skipped: bool, desc: const u8[:]) -> TapLine {
    if tap.planned <= 0 || tap.emitted < 0 || desc.len == 0 || desc.len > 64 {
        return TapLine { ok: false, rc: 1, .. };
    }
    if tap.emitted >= tap.planned {
        return TapLine { ok: false, rc: 2, .. };
    }
    tap.emitted += 1;
    if !passed && !skipped { tap.failed += 1; }
    var buf: u8[>..] = [];
    test_tap_core::format_tap_line(buf, tap.emitted, passed, skipped, desc);
    var res = TapLine { ok: true, rc: 0, test_num: tap.emitted, .. };
    res.line = buf[..];
    return res;
}
