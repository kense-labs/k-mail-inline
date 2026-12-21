namespace mail_inline_core;
import std;

inline fn strip_angles(s: const u8[:]) -> const u8[:] {
    if s.len >= 2 && s[0] == 60 && s[s.len - 1] == 62 { return s[1..s.len - 1]; }
    return s;
}

inline fn safe_inline_mime(m: const u8[:]) -> bool {
    return m == "image/png" || m == "image/jpeg" || m == "image/gif" || m == "image/webp";
}
