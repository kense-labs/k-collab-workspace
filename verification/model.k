import std;
import collab_workspace from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let archs: const bool[2] = [false, true];
    let uids:  const i64[2]  = [10, 99];
    let vers:  const i64[4]  = [0, 2, 3, 5];
    for ai in 0..2 {
        for ui in 0..2 {
            for vi in 0..4 {
                var ws = collab_workspace::Workspace { space_id: 1, archived: archs[ai], version: 5, min_ver: 3, member_count: 1, .. };
                ws.members[0] = 10;
                let exp = !archs[ai] && uids[ui] == 10 && vers[vi] >= 3;
                let r = collab_workspace::open_space(ws, uids[ui], vers[vi]);
                let post = if exp { r.rc == 0 && r.head_ver == 5 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
