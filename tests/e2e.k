import std;
import cache_memo from "..";

fn main() {
    var m = cache_memo::MemoTable { cap: 2, .. };
    let r1 = cache_memo::memoize(m, 4);
    assert(r1.ok && !r1.hit && r1.value == 25 && m.misses == 1);
    let r2 = cache_memo::memoize(m, 4);
    assert(r2.ok && r2.hit && r2.value == 25 && m.hits == 1);

    var bad_m = cache_memo::MemoTable { cap: 0, .. };
    let bad = cache_memo::memoize(bad_m, 4);
    assert(!bad.ok && bad.rc == 1);
    assert(cache_memo::memo_diagnostic(bad.rc) == "invalid memo table capacity");
    print("E2E OK");
}
