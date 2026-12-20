import std;
import mail_inline from "..";

fn main() {
    let parts = "<logo@k.io>|image/png\n<xss@k.io>|text/html\nbanner@k.io|image/webp";
    // 01: resolve valid inline image CID
    var mime: u8[>..] = [];
    let r1 = mail_inline::resolve_cid(parts, "cid:logo@k.io", mime);
    assert(r1.ok && r1.part_index == 0 && mime[..] == "image/png");

    // 02: diagnostics for unsafe text/html inline, missing CID, non-cid URI
    var keep = str("keep");
    let e1 = mail_inline::resolve_cid(parts, "cid:xss@k.io", keep);
    assert(!e1.ok && e1.rc == 3 && mail_inline::inline_diagnostic(e1.rc) == "unsafe_inline_mime_type" && keep[..] == "keep");
    let e2 = mail_inline::resolve_cid(parts, "cid:missing@k.io", keep);
    assert(!e2.ok && e2.rc == 2 && mail_inline::inline_diagnostic(e2.rc) == "cid_part_not_found");
    let e3 = mail_inline::resolve_cid(parts, "https://img", keep);
    assert(!e3.ok && e3.rc == 1 && mail_inline::inline_diagnostic(e3.rc) == "invalid_cid_uri");

    // 03: resolve part index 2
    let r2 = mail_inline::resolve_cid(parts, "cid:banner@k.io", mime);
    assert(r2.ok && r2.part_index == 2 && mime[..] == "image/webp");
    print("E2E OK");
}
