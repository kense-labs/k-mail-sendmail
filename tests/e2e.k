import std;
import mail_sendmail from "..";

fn main() {
    // 01: deliver to 2 recipients within size limit
    let r1 = mail_sendmail::deliver("bot@k.io", "a@k.io,b@k.io", 512, 2, 1024);
    assert(r1.ok && r1.accepted_rcpts == 2 && r1.bytes_queued == 512);

    // 02: diagnostics for CLI flag injection "-t@k.io", too many rcpts, oversized message
    let e1 = mail_sendmail::deliver("-t@k.io", "a@k.io", 100, 2, 1024);
    assert(!e1.ok && e1.rc == 1 && mail_sendmail::sendmail_diagnostic(e1.rc) == "unsafe_envelope_sender");
    let e2 = mail_sendmail::deliver("bot@k.io", "a@k.io,b@k.io,c@k.io", 100, 2, 1024);
    assert(!e2.ok && e2.rc == 2 && mail_sendmail::sendmail_diagnostic(e2.rc) == "invalid_or_unsafe_recipients");
    let e3 = mail_sendmail::deliver("bot@k.io", "a@k.io", 2000, 2, 1024);
    assert(!e3.ok && e3.rc == 3 && mail_sendmail::sendmail_diagnostic(e3.rc) == "message_size_exceeds_limit");

    // 03: zero-byte message allowed
    let r0 = mail_sendmail::deliver("bot@k.io", "a@k.io", 0, 1, 100);
    assert(r0.ok && r0.bytes_queued == 0);
    print("E2E OK");
}
