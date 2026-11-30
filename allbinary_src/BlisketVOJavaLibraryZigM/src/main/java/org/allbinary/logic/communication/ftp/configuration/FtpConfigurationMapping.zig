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
// package org.allbinary.logic.communication.ftp.configuration

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TableMappingInterface = @import("org/allbinary/data/tables/TableMappingInterface.zig").TableMappingInterface;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const FtpConfigurationData = @import("org/allbinary/logic/communication/ftp/configuration/FtpConfigurationData.zig").FtpConfigurationData;
const FtpConfigurationInterface = @import("org/allbinary/logic/communication/ftp/configuration/FtpConfigurationInterface.zig").FtpConfigurationInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const FtpConfigurationMapping = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping";
    ftpConfigurationInterface: ?*FtpConfigurationInterface = null,
    // Implements TableMappingInterface

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(ftpConfigurationInterface: ?*FtpConfigurationInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(ftpConfigurationInterface);
        return this;
    }

    pub fn jinit1(this: *Self, ftpConfigurationInterface: ?*FtpConfigurationInterface) void {
        _ = &this;
        this.initFields();
        this.ftpConfigurationInterface = ftpConfigurationInterface;
    }
    

    pub fn toHashMap(self: *Self) ?*HashMap {
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N65908: { Inheritance.clinit(FtpConfigurationData); break :jclinit_N65908 Inheritance.Declaring(FtpConfigurationData, "SERVER").SERVER; }), self.ftpConfigurationInterface.?.getServer() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N65966: { Inheritance.clinit(FtpConfigurationData); break :jclinit_N65966 Inheritance.Declaring(FtpConfigurationData, "USERNAME").USERNAME; }), self.ftpConfigurationInterface.?.getUserName() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N66024: { Inheritance.clinit(FtpConfigurationData); break :jclinit_N66024 Inheritance.Declaring(FtpConfigurationData, "PASSWORD").PASSWORD; }), self.ftpConfigurationInterface.?.getPassword() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N66082: { Inheritance.clinit(FtpConfigurationData); break :jclinit_N66082 Inheritance.Declaring(FtpConfigurationData, "PATH").PATH; }), self.ftpConfigurationInterface.?.getPath() });
        return Inheritance.upcast(?*HashMap, hashMap);
    }
    

    // throws Exception
    pub fn getKey(self: *Self) ?Object {
        _ = &self;
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, (jclinit_N66165: { Inheritance.clinit(FtpConfigurationData); break :jclinit_N66165 Inheritance.Declaring(FtpConfigurationData, "NAME").NAME; })));
    }
    

    // throws Exception
    pub fn toVector(self: *Self) ?*BasicArrayList {
        const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        _ = Inheritance.call(vector.?, "add", .{ self.ftpConfigurationInterface.?.getServer() });
        _ = Inheritance.call(vector.?, "add", .{ self.ftpConfigurationInterface.?.getUserName() });
        _ = Inheritance.call(vector.?, "add", .{ self.ftpConfigurationInterface.?.getPassword() });
        _ = Inheritance.call(vector.?, "add", .{ self.ftpConfigurationInterface.?.getPath() });
        return Inheritance.upcast(?*BasicArrayList, vector);
    }
};

