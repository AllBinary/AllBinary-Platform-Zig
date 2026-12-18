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
// package org.allbinary.graphics.color

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const BasicColorCacheFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.color.BasicColorCacheFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    hashtable: ?*ABHashtable = null,
    var instance: ?*BasicColorCacheFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = BasicColorCacheFactory.create();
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
        this.hashtable = Inheritance.upcast(?*ABHashtable, Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }));
    }
    

    pub fn getInstance() ?*BasicColorCacheFactory {
        Self.jclinit();
        return Inheritance.upcast(?*BasicColorCacheFactory, Inheritance.upcast(?*BasicColorCacheFactory, BasicColorCacheFactory.instance));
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
    

    pub fn add(self: *Self, basicDefaultColor: ?*BasicColor) void {
        _ = Inheritance.call(self.hashtable.?, "put", .{ Inheritance.callStatic(Integer, "create1", .{ Inheritance.call(basicDefaultColor.?, "intValue", .{  }) }), basicDefaultColor });
    }
    

    pub fn getAndOrCreate(self: *Self, integer: ?*Integer) ?*BasicColor {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        var basicColor: ?*BasicColor = Inheritance.upcast(?*BasicColor, Inheritance.cast(?*BasicColor, Inheritance.call(self.hashtable.?, "get", .{ integer })));
        if (Object.isNull(basicColor)) {
            basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.call(BasicColorFactory.getInstance().?, "createInstance", .{ Inheritance.call(integer.?, "intValue", .{  }) }));
            _ = Inheritance.call(self.hashtable.?, "put", .{ integer, basicColor });
        }
        return Inheritance.upcast(?*BasicColor, basicColor);
    }
};

