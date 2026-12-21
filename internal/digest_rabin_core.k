namespace digest_rabin_core;

import std;

inline fn roll_step(fp: u64, b: u8) -> u64 {
    return ((fp * 257) + b + 1) & 0xffffffff;
}
