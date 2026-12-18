// 
// To change this license header, choose License Headers in Project Properties. 
// To change this template file, choose Tools | Templates 
// and open the template in the editor.  
// Generated Code Do Not Modify
// package org.allbinary.game.multiplayer.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const RemoteInfo = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.multiplayer.layer.RemoteInfo";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    pub const NEW_PLAYER_ID: i32 = 0;
    pub var REMOTE_INFO: ?*RemoteInfo = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        REMOTE_INFO = Inheritance.callStatic(RemoteInfo, "create4", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, -1, -1, RemoteInfo.NEW_PLAYER_ID });
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }
    

    pub fn create4(username: ?*String, actorSessionId: i32, playerInputId: i32, id: i32) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(username, actorSessionId, playerInputId, id);
        return this;
    }

    pub fn jinit4(this: *Self, username: ?*String, actorSessionId: i32, playerInputId: i32, id: i32) void {
        _ = &this;
        _ = username;
        _ = actorSessionId;
        _ = playerInputId;
        _ = id;
    }
};

