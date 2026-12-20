namespace collab_workspace_core;

import std;

fn is_member(members: const i64[:], n: i64, uid: i64) -> bool {
    for i in 0..n {
        if members[i] == uid { return true; }
    }
    return false;
}
