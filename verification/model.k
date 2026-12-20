import std;
import mail_inline from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let parts = "<p0@k>|image/png\n<p1@k>|image/jpeg\n<bad@k>|application/javascript";
    let uris = ["cid:p0@k", "cid:p1@k", "cid:<p0@k>", "cid:bad@k", "cid:none", "http://x", "cid:"];
    let exp_ok = [true, true, true, false, false, false, false];
    for i in 7 {
        var out = str("keep");
        let r = mail_inline::resolve_cid(parts, uris[i], out);
        let post = if exp_ok[i] {
            r.rc == 0 && r.part_index >= 0 && out[..] != "keep"
        } else {
            r.rc != 0 && out[..] == "keep"
        };
        law(i, exp_ok[i], r.ok, post);
    }
}
