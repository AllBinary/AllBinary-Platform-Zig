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
// package org.allbinary.resources

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;

pub const KeyValueFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.resources.KeyValueFactory";
    MAP: ?*ABHashtable = null,
    var instance: ?*KeyValueFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = KeyValueFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.MAP = Inheritance.upcast(?*ABHashtable, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashtable").createHashtable());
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
    

    pub fn getInstance() ?*KeyValueFactory {
        Self.jclinit();
        return Inheritance.upcast(?*KeyValueFactory, Inheritance.upcast(?*KeyValueFactory, KeyValueFactory.instance));
    }
    

    pub fn get(self: *Self, key: ?*String) ?*String {
        if (!Inheritance.call(self.MAP.?, "containsKey", .{ Inheritance.cast(?Object, key) })) {
            return Inheritance.upcast(?*String, key);
        }
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.MAP.?, "get", .{ Inheritance.cast(?Object, key) }))));
    }
};

