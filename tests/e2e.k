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
    assert(widgets_inspector::inspector_diagnostic(0) == "ok");
    assert(widgets_inspector::inspector_diagnostic(1) == "invalid_property_schema");
    assert(widgets_inspector::inspector_diagnostic(2) == "property_readonly");
    assert(widgets_inspector::inspector_diagnostic(3) == "value_out_of_domain");
    assert(widgets_inspector::inspector_diagnostic(99) == "unknown_error");
    var cov_inv = widgets_inspector::PropertySpec { kind: 9, readonly: false, min_v: 0, max_v: 10, current: 0 };
    let cov_r1 = widgets_inspector::inspect_value(cov_inv, 1);
    assert(!cov_r1.ok && cov_r1.rc == 1);
    var cov_bp = widgets_inspector::PropertySpec { kind: 0, readonly: false, min_v: 0, max_v: 5, current: 0 };
    let cov_r3 = widgets_inspector::inspect_value(cov_bp, 2);
    assert(!cov_r3.ok && cov_r3.rc == 3);
    print("E2E OK");
}
