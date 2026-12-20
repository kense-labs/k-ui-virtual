import std;
import ui_virtual from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tr_i in 0..3 {
        for rh_i in 0..2 {
            for sy_i in 0..4 {
                for ov_i in 0..2 {
                    let tr = if tr_i == 0 { 0 } else if tr_i == 1 { 12 } else { 50 };
                    let rh = if rh_i == 0 { 0 } else { 20 };
                    let sy = sy_i * 60;
                    let ov = if ov_i == 0 { 0 } else { 2 };
                    var s = ui_virtual::VirtualSpec { total_rows: tr, row_h: rh, viewport_h: 80, scroll_y: sy, overscan: ov };
                    let exp = rh > 0;
                    let r = ui_virtual::visible_rows(s);
                    let post = if exp {
                        if tr == 0 {
                            r.start_row == 0 && r.end_row == 0 && r.rendered_count == 0
                        } else {
                            let first = sy / rh;
                            let es = if first > ov { first - ov } else { 0 };
                            let cs = if es < tr { es } else { tr };
                            let ee = if first + 5 + ov < tr { first + 5 + ov } else { tr };
                            r.start_row == cs && r.end_row == ee && r.rendered_count == (if ee > cs { ee - cs } else { 0 })
                        }
                    } else {
                        r.rc == 1 && r.rendered_count == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
