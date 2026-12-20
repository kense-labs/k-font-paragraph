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
    print("E2E OK");
}
