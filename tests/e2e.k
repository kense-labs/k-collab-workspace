import std;
import collab_workspace from "..";

fn main() {
    var ws = collab_workspace::Workspace { space_id: 1, archived: false, version: 5, min_ver: 3, member_count: 2, .. };
    ws.members[0] = 10; ws.members[1] = 20;
    let r = collab_workspace::open_space(ws, 10, 4);
    assert(r.ok && r.head_ver == 5);

    let old = collab_workspace::open_space(ws, 10, 2);
    assert(!old.ok && old.rc == 3);
    assert(collab_workspace::workspace_diagnostic(old.rc) == "client_version_too_old");
    print("E2E OK");
}
