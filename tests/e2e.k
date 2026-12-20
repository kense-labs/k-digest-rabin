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

    // Trailing remainder chunk, >32 chunks in-loop, >32 chunks on remainder & diagnostic
    assert(digest_rabin::cut_chunks("abc", 4, 12, 3, plan) == 0 && plan.count == 1 && plan.total_bytes == 3);
    assert(digest_rabin::cut_chunks("012345678901234567890123456789012", 1, 1, 1, plan) == 2);
    var b65: u8[>..] = [];
    for i in 65 { b65.push(65); }
    assert(digest_rabin::cut_chunks(b65[..], 2, 2, 0xffffffff, plan) == 2);
    assert(digest_rabin::rabin_diagnostic(2) == "too_many_chunks");
    print("E2E OK");
}
