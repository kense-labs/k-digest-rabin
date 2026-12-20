import std;
import digest_rabin from "..";

fn main() {
    var plan = digest_rabin::ChunkPlan { .. };
    let data = "0123456789abcdefghijklmnopqrstuvwxyz";
    assert(digest_rabin::cut_chunks(data, 4, 12, 3, plan) == 0);
    assert(plan.total_bytes == data.len && plan.count >= 3);
    for i in plan.count - 1 {
        assert(plan.lengths[i] >= 4 && plan.lengths[i] <= 12);
    }

    let rc_b = digest_rabin::cut_chunks(data, 10, 4, 3, plan);
    assert(rc_b == 1 && digest_rabin::rabin_diagnostic(rc_b) == "invalid_chunk_bounds");
    print("E2E OK");
}
