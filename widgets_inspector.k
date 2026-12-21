namespace widgets_inspector;

import std;
import .internal.widgets_inspector_core;

// kind: 0=bool (0..1), 1=int (min_v..max_v), 2=enum (0..max_v)
struct PropertySpec {
    kind:     i64  = 1,
    readonly: bool = false,
    min_v:    i64  = 0,
    max_v:    i64  = 100,
    current:  i64  = 0,
}

struct InspectResult {
    ok:    bool = false,
    rc:    i64  = 0,
    value: i64  = 0,
    dirty: bool = false,
}

inline fn inspector_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_property_schema"; }
    if rc == 2 { return "property_readonly"; }
    if rc == 3 { return "value_out_of_domain"; }
    return "unknown_error";
}

inline fn inspect_value(prop: PropertySpec&, val: i64) -> InspectResult {
    if !widgets_inspector_core::valid_kind(prop.kind) || prop.max_v < prop.min_v {
        return InspectResult { ok: false, rc: 1, value: prop.current, dirty: false };
    }
    if prop.readonly {
        return InspectResult { ok: false, rc: 2, value: prop.current, dirty: false };
    }
    if prop.kind == 0 && (val != 0 && val != 1) {
        return InspectResult { ok: false, rc: 3, value: prop.current, dirty: false };
    }
    if val < prop.min_v || val > prop.max_v {
        return InspectResult { ok: false, rc: 3, value: prop.current, dirty: false };
    }
    let dirty = prop.current != val;
    prop.current = val;
    return InspectResult { ok: true, rc: 0, value: val, dirty: dirty };
}
