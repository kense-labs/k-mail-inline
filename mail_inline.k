namespace mail_inline;
import std;
import .internal.mail_inline_core;

struct CidResolution {
    ok:         bool = false,
    rc:         i64  = 0,
    part_index: i64  = -1,
}

inline fn inline_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_cid_uri"; }
    if rc == 2 { return "cid_part_not_found"; }
    if rc == 3 { return "unsafe_inline_mime_type"; }
    return "unknown_inline_error";
}

// Parts table: "content_id|mime_type\n" (content_id may be wrapped in <...>)
inline fn resolve_cid(parts: const u8[:], cid_uri: const u8[:], mime_out: u8[>..]&) -> CidResolution {
    if cid_uri.len <= 4 || cid_uri[..4] != "cid:" {
        return CidResolution { ok: false, rc: 1, .. };
    }
    let want = mail_inline_core::strip_angles(cid_uri[4..]);
    if want.len == 0 {
        return CidResolution { ok: false, rc: 1, .. };
    }
    var p_idx: i64 = 0;
    var start: i64 = 0;
    for i in 0..parts.len + 1 {
        if i == parts.len || parts[i] == 10 {
            if i > start {
                let line = parts[start..i];
                var bar: i64 = -1;
                for j in line.len { if line[j] == 124 { bar = j; break; } }
                if bar > 0 && bar + 1 < line.len {
                    let cid = mail_inline_core::strip_angles(line[..bar]);
                    let mime = line[bar + 1..];
                    if cid == want {
                        if !mail_inline_core::safe_inline_mime(mime) {
                            return CidResolution { ok: false, rc: 3, part_index: p_idx };
                        }
                        mime_out.clear();
                        mime_out.append(mime);
                        return CidResolution { ok: true, rc: 0, part_index: p_idx };
                    }
                }
                p_idx += 1;
            }
            start = i + 1;
        }
    }
    return CidResolution { ok: false, rc: 2, .. };
}
