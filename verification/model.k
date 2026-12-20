import std;
import widgets_inspector from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for kind in 0..3 {
        for ro in 0..2 {
            for v_i in 0..5 {
                let v = if v_i == 0 { -1 } else if v_i == 1 { 0 } else if v_i == 2 { 1 } else if v_i == 3 { 5 } else { 15 };
                var p = widgets_inspector::PropertySpec { kind: kind, readonly: ro == 1, min_v: 0, max_v: 10, current: 0 };
                let dom_ok = if kind == 0 { v == 0 || v == 1 } else { v >= 0 && v <= 10 };
                let exp = ro == 0 && dom_ok;
                let r = widgets_inspector::inspect_value(p, v);
                let post = if exp {
                    r.rc == 0 && p.current == v && r.dirty == (v != 0)
                } else {
                    r.rc > 0 && p.current == 0 && !r.dirty
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
