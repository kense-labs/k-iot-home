namespace iot_home;

import std;
import .internal.iot_home_core;

struct HomeEntity {
    entity_id:   i64 = 1,
    last_seq:    i64 = 0,
    state_val:   i64 = 0,
    apply_count: i64 = 0,
}

struct PublishOutcome {
    ok:            bool = false,
    rc:            i64  = 0,
    applied_count: i64  = 0,
    state_val:     i64  = 0,
}

inline fn home_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_entity_id"; }
    return "replayed_event_ignored";
}

inline fn publish_state(ent: HomeEntity&, event_seq: i64, new_state: i64) -> PublishOutcome {
    if !iot_home_core::valid_entity(ent.entity_id) {
        return PublishOutcome { ok: false, rc: 1, .. };
    }
    if event_seq <= ent.last_seq {
        return PublishOutcome { ok: false, rc: 2, applied_count: ent.apply_count, state_val: ent.state_val };
    }
    ent.last_seq = event_seq;
    ent.state_val = new_state;
    ent.apply_count += 1;
    return PublishOutcome { ok: true, rc: 0, applied_count: ent.apply_count, state_val: ent.state_val };
}
