import std;
import ui_virtual from "..";

fn main() {
    var s = ui_virtual::VirtualSpec { total_rows: 100, row_h: 20, viewport_h: 100, scroll_y: 200, overscan: 2 };
    let r = ui_virtual::visible_rows(s);
    assert(r.ok && r.start_row == 8 && r.end_row == 18 && r.rendered_count == 10);

    var bad = ui_virtual::VirtualSpec { total_rows: 10, row_h: 0, viewport_h: 100, scroll_y: 0, overscan: 1 };
    let e = ui_virtual::visible_rows(bad);
    assert(!e.ok && e.rc == 1);
    assert(ui_virtual::virtual_diagnostic(e.rc) == "invalid_virtual_list_spec");

    var empty = ui_virtual::VirtualSpec { total_rows: 0, row_h: 20, viewport_h: 100, scroll_y: 0, overscan: 1 };
    let r2 = ui_virtual::visible_rows(empty);
    assert(r2.ok && r2.rendered_count == 0);
    assert(ui_virtual::virtual_diagnostic(0) == "ok");
    assert(ui_virtual::virtual_diagnostic(1) == "invalid_virtual_list_spec");
    assert(ui_virtual::virtual_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
