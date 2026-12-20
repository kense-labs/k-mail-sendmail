namespace mail_sendmail_core;
import std;

// Safe sendmail address: non-empty, no leading '-', no whitespace/CRLF/shell metachars, contains '@'
fn safe_env_addr(a: const u8[:]) -> bool {
    if a.len < 3 || a[0] == 45 { return false; }
    var ats: i64 = 0;
    for i in a.len {
        let c = a[i];
        if c <= 32 || c == 127 || c == 59 || c == 124 || c == 96 { return false; }
        if c == 64 { ats += 1; }
    }
    return ats == 1;
}
