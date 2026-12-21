namespace collab_workspace;

import std;
import .internal.collab_workspace_core;

struct Workspace {
    space_id:     i64     = 1,
    archived:     bool    = false,
    version:      i64     = 1,
    min_ver:      i64     = 1,
    member_count: i64     = 0,
    members:      i64[16] = [0; 16],
}

struct OpenResult {
    ok:       bool = false,
    rc:       i64  = 0,
    head_ver: i64  = 0,
}

inline fn workspace_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "workspace_is_archived"; }
    if rc == 2 { return "user_not_workspace_member"; }
    return "client_version_too_old";
}

inline fn open_space(sp: Workspace&, user_id: i64, client_ver: i64) -> OpenResult {
    if sp.archived {
        return OpenResult { ok: false, rc: 1, head_ver: sp.version };
    }
    if !collab_workspace_core::is_member(sp.members[..], sp.member_count, user_id) {
        return OpenResult { ok: false, rc: 2, head_ver: 0 };
    }
    if client_ver < sp.min_ver {
        return OpenResult { ok: false, rc: 3, head_ver: sp.version };
    }
    return OpenResult { ok: true, rc: 0, head_ver: sp.version };
}
