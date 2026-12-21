namespace font_paragraph;

import std;
import .internal.font_paragraph_core;

struct ParaResult {
    ok:            bool = false,
    rc:            i64  = 0,
    lines:         i64  = 0,
    max_used_cols: i64  = 0,
}

inline fn paragraph_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_paragraph_width"; }
    if rc == 2 { return "word_exceeds_line_width"; }
    return "unknown_error";
}

inline fn layout_text(text: const u8[:], max_cols: i64) -> ParaResult {
    if max_cols <= 0 {
        return ParaResult { ok: false, rc: 1, .. };
    }
    if text.len == 0 {
        return ParaResult { ok: true, rc: 0, lines: 0, max_used_cols: 0 };
    }
    var lines:  i64 = 0;
    var cur_w:  i64 = 0;
    var peak_w: i64 = 0;
    var i:      i64 = 0;
    while i < text.len {
        while i >= 0 && i < text.len && text[i] == 32 { i += 1; }
        if i >= text.len { break; }
        let w_len = font_paragraph_core::next_word_len(text, i);
        if w_len > max_cols {
            return ParaResult { ok: false, rc: 2, .. };
        }
        if cur_w > 0 && cur_w + 1 + w_len <= max_cols {
            cur_w = cur_w + 1 + w_len;
        } else {
            lines += 1;
            cur_w = w_len;
        }
        if cur_w > peak_w { peak_w = cur_w; }
        i += w_len;
    }
    return ParaResult { ok: true, rc: 0, lines: lines, max_used_cols: peak_w };
}
