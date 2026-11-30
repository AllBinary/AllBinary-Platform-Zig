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
// package org.allbinary.business.context.modules.storefronts

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const Tokenizer = @import("org/allbinary/logic/string/tokens/Tokenizer.zig").Tokenizer;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const URLGLOBALS = @import("org/allbinary/globals/URLGLOBALS.zig").URLGLOBALS;
const BasicStoreFrontInterface = @import("org/allbinary/business/context/modules/storefronts/BasicStoreFrontInterface.zig").BasicStoreFrontInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicStoreFront = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.context.modules.storefronts.BasicStoreFront";
    pub const java_interfaces = .{ BasicStoreFrontInterface };
    name: ?*String = null,
    userName: ?*String = null,
    basketName: ?*String = null,
    homeHostName: ?*String = null,
    homeHostNamePath: ?*String = null,
    hostName: ?*String = null,
    hostNamePath: ?*String = null,
    testHomeHostName: ?*String = null,
    testHomeHostNamePath: ?*String = null,
    testHostName: ?*String = null,
    testHostNamePath: ?*String = null,
    imagePath: ?*String = null,
    staticPath: ?*String = null,
    categoryPath: ?*String = null,
    inventoryControl: ?*String = null,
    subStores: ?*String = null,
    tagLocation: ?*String = null,
    packageLocation: ?*String = null,
    ftp: ?*String = null,
    ftpPath: ?*String = null,
    ftpUserName: ?*String = null,
    ftpPassword: ?*String = null,
    testFtp: ?*String = null,
    testFtpPath: ?*String = null,
    testFtpUserName: ?*String = null,
    testFtpPassword: ?*String = null,
    timeCreated: ?*String = null,
    lastModified: ?*String = null,
    // Implements BasicStoreFrontInterface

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
    

    pub fn create1(storeHashMap: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(storeHashMap);
        return this;
    }

    pub fn jinit1(this: *Self, storeHashMap: ?*HashMap) void {
        _ = &this;
        this.initFields();
        const storeFrontData: ?*StoreFrontData = Inheritance.upcast(?*StoreFrontData, StoreFrontData.getInstance());
        this.name = Inheritance.upcast(@TypeOf(this.name), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "NAME").* })));
        this.userName = Inheritance.upcast(@TypeOf(this.userName), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ (jclinit_N66873: { Inheritance.clinit(UserData); break :jclinit_N66873 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }) })));
        this.basketName = Inheritance.upcast(@TypeOf(this.basketName), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "NAME").* })));
        this.homeHostName = Inheritance.upcast(@TypeOf(this.homeHostName), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "HOMEHOSTNAME").* })));
        this.homeHostNamePath = Inheritance.upcast(@TypeOf(this.homeHostNamePath), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "HOMEHOSTNAMEPATH").* })));
        this.hostName = Inheritance.upcast(@TypeOf(this.hostName), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "HOSTNAME").* })));
        this.hostNamePath = Inheritance.upcast(@TypeOf(this.hostNamePath), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "HOSTNAMEPATH").* })));
        this.testHomeHostName = Inheritance.upcast(@TypeOf(this.testHomeHostName), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTHOMEHOSTNAME").* })));
        this.testHomeHostNamePath = Inheritance.upcast(@TypeOf(this.testHomeHostNamePath), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTHOMEHOSTNAMEPATH").* })));
        this.testHostName = Inheritance.upcast(@TypeOf(this.testHostName), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTHOSTNAME").* })));
        this.testHostNamePath = Inheritance.upcast(@TypeOf(this.testHostNamePath), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTHOSTNAMEPATH").* })));
        this.imagePath = Inheritance.upcast(@TypeOf(this.imagePath), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "IMAGEPATH").* })));
        this.staticPath = Inheritance.upcast(@TypeOf(this.staticPath), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "STATICPATH").* })));
        this.categoryPath = Inheritance.upcast(@TypeOf(this.categoryPath), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "CATEGORYPATH").* })));
        this.inventoryControl = Inheritance.upcast(@TypeOf(this.inventoryControl), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "INVENTORYCONTROL").* })));
        this.subStores = Inheritance.upcast(@TypeOf(this.subStores), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "SUBSTORES").* })));
        this.tagLocation = Inheritance.upcast(@TypeOf(this.tagLocation), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "TAGLOCATION").* })));
        this.packageLocation = Inheritance.upcast(@TypeOf(this.packageLocation), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "PACKAGELOCATION").* })));
        this.ftp = Inheritance.upcast(@TypeOf(this.ftp), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "FTP").* })));
        this.ftpPath = Inheritance.upcast(@TypeOf(this.ftpPath), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "FTPPATH").* })));
        this.ftpUserName = Inheritance.upcast(@TypeOf(this.ftpUserName), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "FTPUSERNAME").* })));
        this.ftpPassword = Inheritance.upcast(@TypeOf(this.ftpPassword), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "FTPPASSWORD").* })));
        this.testFtp = Inheritance.upcast(@TypeOf(this.testFtp), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTFTP").* })));
        this.testFtpPath = Inheritance.upcast(@TypeOf(this.testFtpPath), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTFTPPATH").* })));
        this.testFtpUserName = Inheritance.upcast(@TypeOf(this.testFtpUserName), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTFTPUSERNAME").* })));
        this.testFtpPassword = Inheritance.upcast(@TypeOf(this.testFtpPassword), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(storeFrontData.?, "TESTFTPPASSWORD").* })));
        this.timeCreated = Inheritance.upcast(@TypeOf(this.timeCreated), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").* })));
        this.lastModified = Inheritance.upcast(@TypeOf(this.lastModified), Inheritance.cast(?*String, Inheritance.call(storeHashMap.?, "get", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").* })));
    }
    

    pub fn getTestHtmlPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, URLGLOBALS.getTestHtmlPath() + self.getCurrentHostNamePath());
    }
    

    pub fn getCurrentHostName(self: *Self) ?*String {
        var location: ?*String = null;
        if (URLGLOBALS.isTestingMode()) {
            location = Inheritance.upcast(@TypeOf(location), self.getTestHostName());
        } else {
            location = Inheritance.upcast(@TypeOf(location), self.getHostName());
        }
        return Inheritance.upcast(?*String, location);
    }
    

    pub fn getCurrentHostNamePath(self: *Self) ?*String {
        var location: ?*String = null;
        if (URLGLOBALS.isTestingMode()) {
            location = Inheritance.upcast(@TypeOf(location), self.getTestHostNamePath());
        } else {
            location = Inheritance.upcast(@TypeOf(location), self.getHostNamePath());
        }
        return Inheritance.upcast(?*String, location);
    }
    

    pub fn getCurrentHomeHostName(self: *Self) ?*String {
        var location: ?*String = null;
        if (URLGLOBALS.isTestingMode()) {
            location = Inheritance.upcast(@TypeOf(location), self.getTestHomeHostName());
        } else {
            location = Inheritance.upcast(@TypeOf(location), self.getHomeHostName());
        }
        return Inheritance.upcast(?*String, location);
    }
    

    pub fn getCurrentHomeHostNamePath(self: *Self) ?*String {
        var location: ?*String = null;
        if (URLGLOBALS.isTestingMode()) {
            location = Inheritance.upcast(@TypeOf(location), self.getTestHomeHostNamePath());
        } else {
            location = Inheritance.upcast(@TypeOf(location), self.getHomeHostNamePath());
        }
        return Inheritance.upcast(?*String, location);
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
    

    pub fn getUserName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.userName);
    }
    

    pub fn getBasketName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.basketName);
    }
    

    pub fn getHomeHostName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.homeHostName);
    }
    

    pub fn getHomeHostNamePath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.homeHostNamePath);
    }
    

    pub fn getHostName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.hostName);
    }
    

    pub fn getHostNamePath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.hostNamePath);
    }
    

    pub fn getTestHomeHostName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testHomeHostName);
    }
    

    pub fn getTestHomeHostNamePath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testHomeHostNamePath);
    }
    

    pub fn getTestHostName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testHostName);
    }
    

    pub fn getTestHostNamePath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testHostNamePath);
    }
    

    pub fn getStaticPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.staticPath);
    }
    

    pub fn getCategoryPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.categoryPath);
    }
    

    pub fn getInventoryControl(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.inventoryControl);
    }
    

    // throws Exception
    pub fn getSubStores(self: *Self) ?*BasicArrayList {
        { // try
            const tokenizer: ?*Tokenizer = Inheritance.callStatic(Tokenizer, "create1", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SEMICOLON").* });
            const subStoreVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(tokenizer.?, "getTokensFromString", .{ self.subStores, BasicArrayListD.create() }));
            return Inheritance.upcast(?*BasicArrayList, subStoreVector);
        }
        // catch (Exception e):
//             std.debug.panic("{any}", .{e});
    }
    

    pub fn getTagLocation(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.tagLocation);
    }
    

    pub fn getPackageLocation(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.packageLocation);
    }
    

    pub fn getFtp(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.ftp);
    }
    

    pub fn getFtpUserName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.ftpUserName);
    }
    

    pub fn getFtpPassword(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.ftpPassword);
    }
    

    pub fn getTestFtp(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testFtp);
    }
    

    pub fn getTestFtpUserName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testFtpUserName);
    }
    

    pub fn getTestFtpPassword(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testFtpPassword);
    }
    

    pub fn getFtpPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.ftpPath);
    }
    

    pub fn getTestFtpPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testFtpPath);
    }
    

    pub fn getTimeCreated(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.timeCreated);
    }
    

    pub fn getLastModified(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.lastModified);
    }
};

