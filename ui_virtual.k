namespace ui_virtual;

import std;
import .internal.ui_virtual_core;

struct VirtualSpec {
    total_rows: i64 = 100,
    row_h:      i64 = 24,
    viewport_h: i64 = 120,
    scroll_y:   i64 = 0,
    overscan:   i64 = 2,
}

struct VisibleWindow {
    ok:             bool = false,
    rc:             i64  = 0,
    start_row:      i64  = 0,
    end_row:        i64  = 0,
    rendered_count: i64  = 0,
}

inline fn virtual_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_virtual_list_spec"; }
    return "unknown_error";
}

inline fn visible_rows(spec: VirtualSpec&) -> VisibleWindow {
    if spec.total_rows < 0 || spec.row_h <= 0 || spec.viewport_h <= 0 || spec.scroll_y < 0 || spec.overscan < 0 {
        return VisibleWindow { ok: false, rc: 1, .. };
    }
    if spec.total_rows == 0 {
        return VisibleWindow { ok: true, rc: 0, start_row: 0, end_row: 0, rendered_count: 0 };
    }
    let first = spec.scroll_y / spec.row_h;
    let vis = ui_virtual_core::ceil_div(spec.viewport_h, spec.row_h) + 1;
    let start = if first > spec.overscan { first - spec.overscan } else { 0 };
    let clamped_start = ui_virtual_core::min_i64(start, spec.total_rows);
    let end = ui_virtual_core::min_i64(first + vis + spec.overscan, spec.total_rows);
    let cnt = if end > clamped_start { end - clamped_start } else { 0 };
    return VisibleWindow { ok: true, rc: 0, start_row: clamped_start, end_row: end, rendered_count: cnt };
}
