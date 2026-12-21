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

    let b2 = collab_workspace::open_space(ws, 99, 4);
    assert(!b2.ok && b2.rc == 2);
    ws.archived = true;
    let b1 = collab_workspace::open_space(ws, 10, 4);
    assert(!b1.ok && b1.rc == 1);
    assert(collab_workspace::workspace_diagnostic(0) == "ok");
    assert(collab_workspace::workspace_diagnostic(1) == "workspace_is_archived");
    assert(collab_workspace::workspace_diagnostic(2) == "user_not_workspace_member");
    var ws5 = collab_workspace::Workspace { space_id: 2, archived: false, version: 5, min_ver: 1, member_count: 5, members: [1, 2, 3, 4, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] };
    assert(collab_workspace::open_space(ws5, 5, 1).ok && collab_workspace::open_space(ws5, 3, 1).ok && !collab_workspace::open_space(ws5, 9, 1).ok);
    print("E2E OK");
}
