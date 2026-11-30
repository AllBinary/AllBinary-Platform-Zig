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
// package org.allbinary.business.user

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const UserRole = @import("org/allbinary/business/user/role/UserRole.zig").UserRole;
const UserRoleB = @import("org/allbinary/business/user/role/UserRoleB.zig").UserRoleB;
const UserRoleData = @import("org/allbinary/business/user/role/UserRoleData.zig").UserRoleData;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const UserInterface = @import("org/allbinary/business/user/UserInterface.zig").UserInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CreateUserFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.CreateUserFactory";
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    // throws Exception
    pub fn getInstance(hashMap: ?*HashMap) ?*UserInterface {
        if (!Object.isNull(hashMap)) {
            const roleString: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N65856: { Inheritance.clinit(UserRoleData); break :jclinit_N65856 Inheritance.Declaring(UserRoleData, "NAME").NAME; }))) })));
            if (!Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ roleString })) {
                const role: ?*UserRole = Inheritance.upcast(?*UserRole, Inheritance.callStatic(UserRoleB, "getRole", .{ roleString }));
                return Inheritance.upcast(?*UserInterface, Inheritance.call(role.?.getUserFactory().?, "getInstance", .{ hashMap }));
            } else {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("No Role Specified") }; break :exception error.Exception; }});
            }
        } else {
            std.debug.panic("{any}", .{exception: { _ = .{ String.literal("Null HashMap") }; break :exception error.Exception; }});
        }
    }
};

