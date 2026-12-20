import std;
import iot_home from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let eids: const i64[2] = [0, 5];
    let seqs: const i64[8] = [0, 1, 2, 3, 4, 5, 6, 10];
    for ei in 0..2 {
        for si in 0..8 {
            var e = iot_home::HomeEntity { entity_id: eids[ei], last_seq: 3, state_val: 7, apply_count: 2 };
            let exp = eids[ei] > 0 && seqs[si] > 3;
            let r = iot_home::publish_state(e, seqs[si], 99);
            let post = if exp {
                r.rc == 0 && e.apply_count == 3 && e.state_val == 99 && e.last_seq == seqs[si]
            } else {
                r.rc > 0 && e.apply_count == 2 && e.state_val == 7 && e.last_seq == 3
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
