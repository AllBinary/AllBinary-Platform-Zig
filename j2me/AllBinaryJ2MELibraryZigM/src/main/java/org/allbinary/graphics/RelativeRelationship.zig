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
// package org.allbinary.graphics

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;

pub const RelativeRelationship = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.RelativeRelationship";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    typesAllowedList: ?*BasicArrayList = null,
    x: i32 = 0,
    y: i32 = 0,
    z: i32 = 0,
    pub var NULL_RELATIVE_RELATIONSHIP: ?*RelativeRelationship = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_RELATIVE_RELATIONSHIP = Inheritance.callStatic(RelativeRelationship, "create2", .{ Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*, Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }) });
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
    

    pub fn create2(point: ?*GPoint, typesAllowedList: ?*BasicArrayList) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(point, typesAllowedList);
        return this;
    }

    pub fn jinit2(this: *Self, point: ?*GPoint, typesAllowedList: ?*BasicArrayList) void {
        _ = &this;
        this.initFields();
        this.x = Inheritance.call(point.?, "getX", .{  });
        this.y = Inheritance.call(point.?, "getY", .{  });
        this.z = Inheritance.call(point.?, "getZ", .{  });
        this.typesAllowedList = typesAllowedList;
    }
    

    pub fn getX(self: *Self) i32 {
        return self.x;
    }
    

    pub fn getY(self: *Self) i32 {
        return self.y;
    }
    

    pub fn getZ(self: *Self) i32 {
        return self.z;
    }
    

    pub fn getTypesAllowedList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.typesAllowedList);
    }
    

    pub fn setTypesAllowedList(self: *Self, typesAllowedList: ?*BasicArrayList) void {
        self.typesAllowedList = typesAllowedList;
    }
};

