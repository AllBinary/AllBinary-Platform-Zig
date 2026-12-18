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
// package org.allbinary.media.graphics.geography.map

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const GeographicMapCellType = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellType.zig").GeographicMapCellType;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GeographicMapCellTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    geographicMapCellTypeArray: []?*GeographicMapCellType = &.{},
    var instance: ?*GeographicMapCellTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GeographicMapCellTypeFactory.create();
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.geographicMapCellTypeArray = array_N65805: { const array_N65805_array = Inheritance.allocateArray(?*GeographicMapCellType, @intCast(512)) catch unreachable; @memset(array_N65805_array, null); break :array_N65805 array_N65805_array; };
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
    

    pub fn getInstance() ?*GeographicMapCellTypeFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GeographicMapCellTypeFactory, Inheritance.upcast(?*GeographicMapCellTypeFactory, GeographicMapCellTypeFactory.instance));
    }
    

    pub fn get(self: *Self, @"type": i32) ?*GeographicMapCellType {
        return Inheritance.upcast(?*GeographicMapCellType, self.geographicMapCellTypeArray[@intCast(@"type")]);
    }
    

    pub fn getGeographicMapCellTypeArray(self: *Self) []?*GeographicMapCellType {
        return self.geographicMapCellTypeArray;
    }
    

    pub fn getStartType(self: *Self) i32 {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getEndType(self: *Self) i32 {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn getEmptyType(self: *Self) i32 {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn isPath(self: *Self, cellType: ?*GeographicMapCellType) bool {
        _ = cellType;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

