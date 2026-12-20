import std;
import iot_home from "..";

fn main() {
    var e = iot_home::HomeEntity { entity_id: 10, last_seq: 0, state_val: 0, apply_count: 0 };
    let r1 = iot_home::publish_state(e, 1, 1);
    assert(r1.ok && r1.applied_count == 1 && e.state_val == 1);
    let r2 = iot_home::publish_state(e, 1, 0); // replay after reconnect
    assert(!r2.ok && r2.rc == 2 && e.apply_count == 1 && e.state_val == 1);
    assert(iot_home::home_diagnostic(r2.rc) == "replayed_event_ignored");

    var bad_e = iot_home::HomeEntity { entity_id: 0, last_seq: 0, state_val: 0, apply_count: 0 };
    let b1 = iot_home::publish_state(bad_e, 1, 1);
    assert(!b1.ok && b1.rc == 1);
    assert(iot_home::home_diagnostic(0) == "ok");
    assert(iot_home::home_diagnostic(1) == "invalid_entity_id");
    print("E2E OK");
}
