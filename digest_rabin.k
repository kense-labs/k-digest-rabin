namespace digest_rabin;

import std;
import .internal.digest_rabin_core;

struct ChunkPlan {
    lengths:     i64[32] = [0; 32],
    count:       i64     = 0,
    total_bytes: i64     = 0,
}

inline fn rabin_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_chunk_bounds"; }
    return "too_many_chunks";
}

inline fn cut_chunks(data: const u8[:], min_sz: i64, max_sz: i64, mask: u64, out: ChunkPlan&) -> i64 {
    var next = ChunkPlan { .. };
    if min_sz <= 0 || max_sz < min_sz || mask == 0 {
        return 1;
    }
    var cur_len: i64 = 0;
    var fp:      u64 = 0;
    for i in data.len {
        fp = digest_rabin_core::roll_step(fp, data[i]);
        cur_len += 1;
        let hit = cur_len >= min_sz && ((fp & mask) == 0);
        if hit || cur_len == max_sz {
            if next.count >= 32 {
                return 2;
            }
            next.lengths[(next.count) & 31] = cur_len;
            next.count += 1;
            next.total_bytes += cur_len;
            cur_len = 0;
            fp = 0;
        }
    }
    if cur_len > 0 {
        if next.count >= 32 {
            return 2;
        }
        next.lengths[(next.count) & 31] = cur_len;
        next.count += 1;
        next.total_bytes += cur_len;
    }
    out = next;
    return 0;
}
