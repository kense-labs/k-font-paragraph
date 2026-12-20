import std;
import font_paragraph from "..";

fn main() {
    let r = font_paragraph::layout_text("hi ok world", 6);
    assert(r.ok && r.lines == 2 && r.max_used_cols == 5);

    let too_wide = font_paragraph::layout_text("superlong", 5);
    assert(!too_wide.ok && too_wide.rc == 2);
    assert(font_paragraph::paragraph_diagnostic(too_wide.rc) == "word_exceeds_line_width");

    let empty = font_paragraph::layout_text("", 10);
    assert(empty.ok && empty.lines == 0);
    assert(font_paragraph::paragraph_diagnostic(0) == "ok");
    assert(font_paragraph::paragraph_diagnostic(1) == "invalid_paragraph_width");
    assert(font_paragraph::paragraph_diagnostic(2) == "word_exceeds_line_width");
    assert(font_paragraph::paragraph_diagnostic(99) == "unknown_error");
    let cov_r_1 = font_paragraph::layout_text("hi ok world", 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
