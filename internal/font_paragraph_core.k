namespace font_paragraph_core;

fn next_word_len(s: const u8[:], pos: i64) -> i64 {
    var n: i64 = 0;
    while pos + n < s.len && s[pos + n] != 32 {
        n += 1;
    }
    return n;
}
