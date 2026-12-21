namespace cache_memo;

import std;
import .internal.cache_memo_core;

struct MemoTable {
    cap:    i64    = 4,
    len:    i64    = 0,
    cursor: i64    = 0,
    hits:   i64    = 0,
    misses: i64    = 0,
    args:   i64[8] = [0; 8],
    outs:   i64[8] = [0; 8],
}

struct MemoResult {
    ok:    bool = false,
    rc:    i64  = 0,
    value: i64  = 0,
    hit:   bool = false,
}

inline fn memo_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid memo table capacity";
}

inline fn memoize(m: MemoTable&, arg: i64) -> MemoResult {
    if m.cap <= 0 || m.cap > 8 {
        return MemoResult { ok: false, rc: 1, value: 0, hit: false };
    }
    for i in 0..m.len {
        if m.args[(i) & 7] == arg {
            m.hits += 1;
            return MemoResult { ok: true, rc: 0, value: m.outs[(i) & 7], hit: true };
        }
    }
    let val = cache_memo_core::target_fn(arg);
    m.misses += 1;
    if m.len < m.cap {
        m.args[(m.len) & 7] = arg;
        m.outs[(m.len) & 7] = val;
        m.len += 1;
    } else {
        let s = m.cursor % m.cap;
        m.args[(s) & 7] = arg;
        m.outs[(s) & 7] = val;
        m.cursor += 1;
    }
    return MemoResult { ok: true, rc: 0, value: val, hit: false };
}
