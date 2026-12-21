namespace collab_workspace_core;

import std;

inline fn is_member(members: const i64[:], n: i64, uid: i64) -> bool {
    let lim = if n < members.len { n } else { members.len };
    let s = members[0..lim];
    var i = 0;
    while i + 4 <= lim {
        if ((if s[i] == uid { 1 } else { 0 }) | (if s[i + 1] == uid { 1 } else { 0 }) | (if s[i + 2] == uid { 1 } else { 0 }) | (if s[i + 3] == uid { 1 } else { 0 })) != 0 { return true; }
        i += 4;
    }
    while i < lim {
        if s[i] == uid { return true; }
        i += 1;
    }
    return false;
}
