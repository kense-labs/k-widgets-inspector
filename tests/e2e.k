import std;
import widgets_inspector from "..";

fn main() {
    var p = widgets_inspector::PropertySpec { kind: 1, readonly: false, min_v: 0, max_v: 50, current: 10 };
    let r = widgets_inspector::inspect_value(p, 35);
    assert(r.ok && r.value == 35 && r.dirty && p.current == 35);

    let oob = widgets_inspector::inspect_value(p, 99);
    assert(!oob.ok && oob.rc == 3 && p.current == 35);
    assert(widgets_inspector::inspector_diagnostic(oob.rc) == "value_out_of_domain");

    p.readonly = true;
    let ro = widgets_inspector::inspect_value(p, 20);
    assert(!ro.ok && ro.rc == 2);
    print("E2E OK");
}
