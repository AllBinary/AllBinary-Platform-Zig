// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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
// package org.allbinary.business.user.role

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasicUserRole = @import("org/allbinary/business/user/role/BasicUserRole.zig").BasicUserRole;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicUserRoles = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.role.BasicUserRoles";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    roleVector: ?*BasicArrayList = null,
    var instance: ?*BasicUserRoles = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = BasicUserRoles.create();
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
        this.roleVector = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
    

    pub fn getInstance() ?*BasicUserRoles {
        Self.jclinit();
        return Inheritance.upcast(?*BasicUserRoles, Inheritance.upcast(?*BasicUserRoles, BasicUserRoles.instance));
    }
    

    // throws Exception
    pub fn getRole(self: *Self, role: ?*String) ?*BasicUserRole {
        const roleVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getAll", .{  }));
        const size: i32 = Inheritance.call(roleVector.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const userRole: ?*BasicUserRole = Inheritance.upcast(?*BasicUserRole, Inheritance.cast(?*BasicUserRole, Inheritance.call(roleVector.?, "get", .{ index })));
            if (Inheritance.call(role.?, "compareTo", .{ Object.toString(Object.of(userRole)) }) == 0) {
                return Inheritance.upcast(?*BasicUserRole, userRole);
            }
            }
        }
        std.debug.panic("java.lang.Exception: {s}", .{String.text(String.literal("Unable to get role - Unknown Role"))});
    }
    

    pub fn getAll(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.roleVector);
    }
};

