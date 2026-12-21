namespace font_paragraph_core;

inline fn next_word_len(s: const u8[:], pos: i64) -> i64 {
    var p = pos;
    while p >= 0 && p < s.len && s[p] != 32 {
        p += 1;
    }
    return p - pos;
}
