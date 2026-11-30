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
const FtpConfigurationData = @import("org/allbinary/logic/communication/ftp/configuration/FtpConfigurationData.zig").FtpConfigurationData;
const FtpConfigurationInterface = @import("org/allbinary/logic/communication/ftp/configuration/FtpConfigurationInterface.zig").FtpConfigurationInterface;

pub const FtpConfiguration = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.ftp.configuration.FtpConfiguration";
    pub const java_interfaces = .{ FtpConfigurationInterface };
    ftpServer: ?*String = null,
    ftpPath: ?*String = null,
    ftpUserName: ?*String = null,
    ftpPassword: ?*String = null,
    // Implements FtpConfigurationInterface

    fn initFields(this: *Self) void {
        _ = this;
        
        
        
        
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
    

    pub fn create1(hashMap: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(hashMap);
        return this;
    }

    pub fn jinit1(this: *Self, hashMap: ?*HashMap) void {
        _ = &this;
        this.initFields();
        this.ftpServer = Inheritance.upcast(@TypeOf(this.ftpServer), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ (jclinit_N65808: { Inheritance.clinit(FtpConfigurationData); break :jclinit_N65808 Inheritance.Declaring(FtpConfigurationData, "SERVER").SERVER; }) })));
        this.ftpPath = Inheritance.upcast(@TypeOf(this.ftpPath), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ (jclinit_N65875: { Inheritance.clinit(FtpConfigurationData); break :jclinit_N65875 Inheritance.Declaring(FtpConfigurationData, "PATH").PATH; }) })));
        this.ftpUserName = Inheritance.upcast(@TypeOf(this.ftpUserName), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ (jclinit_N65942: { Inheritance.clinit(FtpConfigurationData); break :jclinit_N65942 Inheritance.Declaring(FtpConfigurationData, "USERNAME").USERNAME; }) })));
        this.ftpPassword = Inheritance.upcast(@TypeOf(this.ftpPassword), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ (jclinit_N66009: { Inheritance.clinit(FtpConfigurationData); break :jclinit_N66009 Inheritance.Declaring(FtpConfigurationData, "PASSWORD").PASSWORD; }) })));
    }
    

    pub fn getServer(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.ftpServer);
    }
    

    pub fn getPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.ftpPath);
    }
    

    pub fn getUserName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.ftpUserName);
    }
    

    pub fn getPassword(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.ftpPassword);
    }
    

    pub fn setServer(self: *Self, value: ?*String) void {
        self.ftpServer = value;
    }
    

    pub fn setPath(self: *Self, value: ?*String) void {
        self.ftpPath = value;
    }
    

    pub fn setUserName(self: *Self, value: ?*String) void {
        self.ftpUserName = value;
    }
    

    pub fn setPassword(self: *Self, value: ?*String) void {
        self.ftpPassword = value;
    }
};

