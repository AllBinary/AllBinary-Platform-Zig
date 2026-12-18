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
// package org.allbinary.business.init

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DebugFactory = @import("org/allbinary/debug/DebugFactory.zig").DebugFactory;
const NoDebug = @import("org/allbinary/debug/NoDebug.zig").NoDebug;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;

pub const LicenseInitInfo = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.init.LicenseInitInfo";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    id: ?*String = null,
    serverList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        this.id = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.serverList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }
    

    pub fn create() *Self {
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
    

    pub fn getLicenseId(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.id);
    }
    

    pub fn getServer(self: *Self, index: i32) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.serverList.?, "get", .{ index }))));
    }
    

    pub fn getNumberOfServers(self: *Self) i32 {
        return Inheritance.call(self.serverList.?, "size", .{  });
    }
    

    pub fn setLicenseId(self: *Self, value: ?*String) void {
        self.id = value;
    }
    

    pub fn clearServers(self: *Self) void {
        _ = Inheritance.call(self.serverList.?, "clear", .{  });
    }
    

    pub fn setServer(self: *Self, value: ?*String, index: i32) void {
        _ = Inheritance.call(self.serverList.?, "addAt", .{ index, value });
    }
    

    pub fn addServer(self: *Self, value: ?*String) void {
        _ = Inheritance.call(self.serverList.?, "add", .{ value });
    }
    

    pub fn getServerList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.serverList);
    }
    

    pub fn setServerList(self: *Self, servers: ?*BasicArrayList) void {
        if (Object.same(DebugFactory.getInstance(), NoDebug.getInstance())) {
            self.serverList = servers;
        }
    }
};

