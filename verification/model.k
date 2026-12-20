import std;
import cache_memo from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let caps: i64[4] = [0, 1, 8, 9];
    var idx: i64 = 0;
    for ci in 0..4 {
        let cap = caps[ci];
        for arg in 0..4 {
            var m = cache_memo::MemoTable { cap: cap, .. };
            if cap >= 1 && cap <= 8 {
                m.args[0] = 2; m.outs[0] = 9; m.len = 1;
            }
            let exp = cap >= 1 && cap <= 8;
            let hit = exp && arg == 2;
            let wv = (arg + 1) * (arg + 1);
            let r = cache_memo::memoize(m, arg);
            let post = if exp {
                r.rc == 0 && r.value == wv && r.hit == hit && m.len <= cap
            } else {
                r.rc > 0 && !r.hit
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
