// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.media.audio

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Player = @import("javax/microedition/media/Player.zig").Player;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;

pub const PlayerStateUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.audio.PlayerStateUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    commonStrings: ?*CommonStrings = null,
    UNREALIZED: ?*String = null,
    REALIZED: ?*String = null,
    PREFETCHED: ?*String = null,
    STARTED: ?*String = null,
    CLOSED: ?*String = null,
    var instance: ?*PlayerStateUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = PlayerStateUtil.create();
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

    fn initFields(this: *Self) void {
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.UNREALIZED = String.literal("UNREALIZED");
        this.REALIZED = String.literal("REALIZED");
        this.PREFETCHED = String.literal("PREFETCHED");
        this.STARTED = String.literal("STARTED");
        this.CLOSED = String.literal("CLOSED");
    }

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getInstance() ?*PlayerStateUtil {
        Self.jclinit();
        return Inheritance.upcast(?*PlayerStateUtil, Inheritance.upcast(?*PlayerStateUtil, PlayerStateUtil.instance));
    }
    

    pub fn convert(self: *Self, state: i32) ?*String {
        if (state == (jclinit_N66008: { Inheritance.clinit(Player); break :jclinit_N66008 Inheritance.Declaring(Player, "UNREALIZED").UNREALIZED; })) {
            return Inheritance.upcast(?*String, self.UNREALIZED);
        } else if (state == (jclinit_N66040: { Inheritance.clinit(Player); break :jclinit_N66040 Inheritance.Declaring(Player, "REALIZED").REALIZED; })) {
            return Inheritance.upcast(?*String, self.REALIZED);
        } else if (state == (jclinit_N66072: { Inheritance.clinit(Player); break :jclinit_N66072 Inheritance.Declaring(Player, "PREFETCHED").PREFETCHED; })) {
            return Inheritance.upcast(?*String, self.PREFETCHED);
        } else if (state == (jclinit_N66104: { Inheritance.clinit(Player); break :jclinit_N66104 Inheritance.Declaring(Player, "STARTED").STARTED; })) {
            return Inheritance.upcast(?*String, self.STARTED);
        } else if (state == (jclinit_N66136: { Inheritance.clinit(Player); break :jclinit_N66136 Inheritance.Declaring(Player, "CLOSED").CLOSED; })) {
            return Inheritance.upcast(?*String, self.CLOSED);
        }
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "UNKNOWN").*));
    }
};

