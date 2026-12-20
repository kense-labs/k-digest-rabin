namespace digest_rabin_core;

import std;

fn roll_step(fp: u64, b: u8) -> u64 {
    return ((fp * 257) + (b as u64) + 1) & 0xffffffff;
}
