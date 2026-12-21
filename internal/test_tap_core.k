namespace test_tap_core;

import std;

inline fn format_tap_line(out: u8[>..]&, num: i64, passed: bool, skipped: bool, desc: const u8[:]) {
    if passed || skipped { out.append("ok "); } else { out.append("not ok "); }
    out.append(str(num)[..]);
    out.append(" - ");
    out.append(desc);
    if skipped { out.append(" # SKIP"); }
}
