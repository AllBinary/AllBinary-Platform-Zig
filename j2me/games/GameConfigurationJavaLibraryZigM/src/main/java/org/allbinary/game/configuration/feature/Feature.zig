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
// package org.allbinary.game.configuration.feature

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ChangedGameFeatureListener = @import("org/allbinary/game/configuration/event/ChangedGameFeatureListener.zig").ChangedGameFeatureListener;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;

pub const Feature = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.feature.Feature";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    name: ?*String = null,
    var hashtable: ?*ABHashtable = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        hashtable = Inheritance.upcast(?*ABHashtable, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashtable").createHashtable());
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
        _ = this;
        
    }
    

    pub fn create1(name: ?*String) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(name);
        return this;
    }

    pub fn jinit1(this: *Self, name: ?*String) void {
        _ = &this;
        this.initFields();
        this.name = name;
        _ = Inheritance.callStatic(Feature, "add", .{ name, this });
        _ = Inheritance.call(ChangedGameFeatureListener.getInstance().?, "add", .{ this });
    }
    

    pub fn getInstance(name: ?*String) ?*Feature {
        Self.jclinit();
        return Inheritance.upcast(?*Feature, Inheritance.upcast(?*Feature, Inheritance.cast(?*Feature, Inheritance.call(Feature.hashtable.?, "get", .{ name }))));
    }
    

    pub fn add(name: ?*String, gameFeature: ?*Feature) void {
        Self.jclinit();
        _ = Inheritance.call(Feature.hashtable.?, "put", .{ name, gameFeature });
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.call(self, "getName", .{  }));
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
};

