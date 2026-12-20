import std;
import mail_sendmail from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let senders = ["a@k.io", "-bad@k.io"];
    let rcpts = ["x@k.io", "x@k.io,y@k.io", "x@k.io,y@k.io,z@k.io"];
    let rcnts = [1, 2, 3];
    let szs = [100, 1001];
    for si in 2 {
        for ri in 3 {
            for bi in 2 {
                let r = mail_sendmail::deliver(senders[si], rcpts[ri], szs[bi], 2, 1000);
                let exp = si == 0 && rcnts[ri] <= 2 && szs[bi] <= 1000;
                let post = if exp {
                    r.rc == 0 && r.accepted_rcpts == rcnts[ri] && r.bytes_queued == szs[bi]
                } else {
                    r.rc != 0 && r.accepted_rcpts == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
