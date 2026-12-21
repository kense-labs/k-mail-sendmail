namespace mail_sendmail;
import std;
import .internal.mail_sendmail_core;

struct DeliverReceipt {
    ok:             bool = false,
    rc:             i64  = 0,
    accepted_rcpts: i64  = 0,
    bytes_queued:   i64  = 0,
}

inline fn sendmail_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsafe_envelope_sender"; }
    if rc == 2 { return "invalid_or_unsafe_recipients"; }
    if rc == 3 { return "message_size_exceeds_limit"; }
    return "unknown_sendmail_error";
}

// rcpts separated by ','
inline fn deliver(
    sender:    const u8[:],
    rcpts:     const u8[:],
    msg_bytes: i64,
    max_rcpts: i64,
    max_bytes: i64,
) -> DeliverReceipt {
    if !mail_sendmail_core::safe_env_addr(sender) {
        return DeliverReceipt { ok: false, rc: 1, .. };
    }
    if max_rcpts < 1 || rcpts.len == 0 {
        return DeliverReceipt { ok: false, rc: 2, .. };
    }
    var rcpt_count: i64 = 0;
    var start:      i64 = 0;
    for i in 0..rcpts.len + 1 {
        if i == rcpts.len || rcpts[i] == 44 {
            let r = mail_sendmail_core::_k_sub(rcpts[..], start, i);
            if !mail_sendmail_core::safe_env_addr(r) {
                return DeliverReceipt { ok: false, rc: 2, .. };
            }
            rcpt_count += 1;
            start = i + 1;
        }
    }
    if rcpt_count < 1 || rcpt_count > max_rcpts {
        return DeliverReceipt { ok: false, rc: 2, .. };
    }
    if msg_bytes < 0 || max_bytes < 0 || msg_bytes > max_bytes {
        return DeliverReceipt { ok: false, rc: 3, .. };
    }
    return DeliverReceipt { ok: true, rc: 0, accepted_rcpts: rcpt_count, bytes_queued: msg_bytes };
}
