namespace ui_virtual_core;

fn ceil_div(a: i64, b: i64) -> i64 {
    if a <= 0 { return 0; }
    return (a + b - 1) / b;
}

fn min_i64(a: i64, b: i64) -> i64 { return if a < b { a } else { b }; }
