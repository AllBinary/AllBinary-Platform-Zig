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
// package org.allbinary.business.init.db

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DbInitInfo = @import("org/allbinary/business/init/db/DbInitInfo.zig").DbInitInfo;

pub const StaticPagesDbInitInfo = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.init.db.StaticPagesDbInitInfo";
    base: DbInitInfo = undefined,
    const INITFILE: ?*String = String.literal("staticpagesbinitdata.dat");
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ StaticPagesDbInitInfo.INITFILE, true });
        Inheritance.bindOverrides(this);
    }
    

    pub fn create1(read: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(read);
        return this;
    }

    pub fn jinit1(this: *Self, read: bool) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ StaticPagesDbInitInfo.INITFILE, read });
        Inheritance.bindOverrides(this);
    }
};

