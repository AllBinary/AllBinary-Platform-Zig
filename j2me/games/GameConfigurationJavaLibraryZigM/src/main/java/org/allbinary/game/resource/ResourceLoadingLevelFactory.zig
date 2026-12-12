//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.resource

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ResourceLoadingLevel = @import("org/allbinary/game/resource/ResourceLoadingLevel.zig").ResourceLoadingLevel;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const ResourceLoadingLevelFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.resource.ResourceLoadingLevelFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    LOAD_EARLY: ?*ResourceLoadingLevel = null,
    LOAD_TOUCH: ?*ResourceLoadingLevel = null,
    LOAD_GAME: ?*ResourceLoadingLevel = null,
    LEVEL: ?*ResourceLoadingLevel = null,
    MAX_LEVEL: ?*ResourceLoadingLevel = null,
    LOAD_ALL: ?*ResourceLoadingLevel = null,
    RESOURCE_LOADING_LEVEL_ARRAY: []?*ResourceLoadingLevel = &.{},
    var instance: ?*ResourceLoadingLevelFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ResourceLoadingLevelFactory.create();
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
        this.LOAD_EARLY = Inheritance.callStatic(ResourceLoadingLevel, "create2", .{ String.literal("Load Early"), @as(i32, std.math.maxInt(i32)) });
        this.LOAD_TOUCH = Inheritance.callStatic(ResourceLoadingLevel, "create2", .{ String.literal("Load Touch"), @as(i32, std.math.maxInt(i32)) - 1 });
        this.LOAD_GAME = Inheritance.callStatic(ResourceLoadingLevel, "create2", .{ String.literal("Load Game"), @as(i32, std.math.maxInt(i32)) - 2 });
        this.LEVEL = Inheritance.callStatic(ResourceLoadingLevel, "create2", .{ String.literal("Level"), @as(i32, std.math.maxInt(i32)) - 99 });
        this.MAX_LEVEL = Inheritance.callStatic(ResourceLoadingLevel, "create2", .{ String.literal("Max Level"), @as(i32, std.math.maxInt(i32)) - 100 });
        this.LOAD_ALL = Inheritance.callStatic(ResourceLoadingLevel, "create2", .{ String.literal("Load All"), -1 });
        this.RESOURCE_LOADING_LEVEL_ARRAY = (allocator.dupe(?*ResourceLoadingLevel, &[_]?*ResourceLoadingLevel{ Inheritance.upcast(?*ResourceLoadingLevel, this.LOAD_ALL), Inheritance.upcast(?*ResourceLoadingLevel, this.MAX_LEVEL), Inheritance.upcast(?*ResourceLoadingLevel, this.LEVEL), Inheritance.upcast(?*ResourceLoadingLevel, this.LOAD_GAME), Inheritance.upcast(?*ResourceLoadingLevel, this.LOAD_TOUCH), Inheritance.upcast(?*ResourceLoadingLevel, this.LOAD_EARLY) }) catch unreachable);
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
    

    pub fn getInstance() ?*ResourceLoadingLevelFactory {
        Self.jclinit();
        return Inheritance.upcast(?*ResourceLoadingLevelFactory, Inheritance.upcast(?*ResourceLoadingLevelFactory, ResourceLoadingLevelFactory.instance));
    }
    

    pub fn getLevelString(self: *Self, level: i32) ?*String {
        {
            var index: i32 = 0;
            while (index < @as(i32, @intCast(self.RESOURCE_LOADING_LEVEL_ARRAY.len))) : (index += 1) {
            if (level == Inheritance.call(self.RESOURCE_LOADING_LEVEL_ARRAY[@intCast(index)].?, "getLevel", .{  })) {
                return Inheritance.upcast(?*String, Inheritance.call(self.RESOURCE_LOADING_LEVEL_ARRAY[@intCast(index)].?, "getName", .{  }));
            }
            }
        }
        return Inheritance.upcast(?*String, String.valueOf(level));
    }
};

