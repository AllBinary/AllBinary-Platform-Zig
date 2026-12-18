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
// package org.allbinary.media.graphics.geography.pathfinding

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PathCacheFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    basicArrayListUtil: ?*BasicArrayListUtil = null,
    hashtable: ?*ABHashtable = null,
    var pathFactory: ?*PathCacheFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        pathFactory = PathCacheFactory.create();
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
        this.basicArrayListUtil = Inheritance.upcast(?*BasicArrayListUtil, BasicArrayListUtil.getInstance());
        this.hashtable = Inheritance.upcast(?*ABHashtable, Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }));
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
    

    pub fn getInstance() ?*PathCacheFactory {
        Self.jclinit();
        return Inheritance.upcast(?*PathCacheFactory, Inheritance.upcast(?*PathCacheFactory, PathCacheFactory.pathFactory));
    }
    

    pub fn getSize(self: *Self) i32 {
        return Inheritance.call(self.hashtable.?, "size", .{  });
    }
    

    pub fn add(self: *Self, pathId: ?*Integer, list: ?*BasicArrayList) void {
        _ = Inheritance.call(self.hashtable.?, "put", .{ pathId, list });
    }
    

    pub fn remove(self: *Self, pathId: ?*Integer) void {
        _ = Inheritance.call(self.hashtable.?, "remove", .{ pathId });
    }
    

    // throws Exception
    pub fn removeAll(self: *Self) void {
        _ = Inheritance.call(self.hashtable.?, "clear", .{  });
        if (Inheritance.call(self.hashtable.?, "size", .{  }) > 0) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("Did not clear"))}); return; }
        }
    }
    

    // throws Exception
    pub fn getOrCreate(self: *Self, pathIdInteger: ?*Integer) ?*BasicArrayList {
        var listCanBeNull: ?Object = Inheritance.upcast(?Object, Inheritance.call(self.hashtable.?, "get", .{ pathIdInteger }));
        if (Object.isNull(listCanBeNull)) {
            listCanBeNull = Inheritance.upcast(@TypeOf(listCanBeNull), Inheritance.call(self.basicArrayListUtil.?, "getImmutableInstance", .{  }));
        }
        return Inheritance.upcast(?*BasicArrayList, Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, listCanBeNull)));
    }
};

