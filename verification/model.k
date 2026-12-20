import std;
import digest_rabin from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let data = "abcdefghijklmnopqrstuvwx";
    var idx: i64 = 0;
    for min_s in 1..5 {
        for max_s in 1..5 {
            for mask_i in 2 {
                let mask: u64 = if mask_i == 0 { 3 } else { 0 };
                let expected = min_s <= max_s && mask != 0;
                var plan = digest_rabin::ChunkPlan { .. };
                let rc = digest_rabin::cut_chunks(data, min_s, max_s, mask, plan);
                let actual = rc == 0;
                var bounds_ok = plan.total_bytes == data.len;
                if expected {
                    for j in plan.count {
                        if plan.lengths[j] > max_s { bounds_ok = false; }
                        if j + 1 < plan.count && plan.lengths[j] < min_s { bounds_ok = false; }
                    }
                }
                let post = if expected { bounds_ok && plan.count > 0 } else { plan.count == 0 && rc != 0 };
                law(idx, expected, actual, post);
                idx += 1;
            }
        }
    }
}
