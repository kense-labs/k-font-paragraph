import std;
import font_paragraph from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for s_i in 0..4 {
        for mc_i in 0..4 {
            let s: const u8[:] = if s_i == 0 { "" } else if s_i == 1 { "ab cd" } else if s_i == 2 { "a bb ccc" } else { "hello" };
            let mc = if mc_i == 0 { 0 } else if mc_i == 1 { 3 } else if mc_i == 2 { 5 } else { 10 };
            let max_w = if s_i == 0 { 0 } else if s_i == 1 { 2 } else if s_i == 2 { 3 } else { 5 };
            let exp = mc > 0 && max_w <= mc;
            let r = font_paragraph::layout_text(s, mc);
            let el = if !exp || s_i == 0 { 0 }
                else if s_i == 1 { if mc >= 5 { 1 } else { 2 } }
                else if s_i == 2 { if mc >= 8 { 1 } else if mc >= 4 { 2 } else { 3 } }
                else { 1 };
            let post = if exp {
                r.rc == 0 && r.lines == el && r.max_used_cols <= mc
            } else {
                r.rc > 0 && r.lines == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
