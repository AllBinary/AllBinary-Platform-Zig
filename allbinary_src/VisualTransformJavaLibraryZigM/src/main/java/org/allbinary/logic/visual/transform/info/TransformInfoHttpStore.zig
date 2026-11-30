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
// package org.allbinary.logic.visual.transform.info

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const StoreFrontInterface = @import("org/allbinary/business/context/modules/storefront/StoreFrontInterface.zig").StoreFrontInterface;
const FREEBLISKET_PATH_GLOBALS = @import("org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.zig").FREEBLISKET_PATH_GLOBALS;
const URLGLOBALS = @import("org/allbinary/globals/URLGLOBALS.zig").URLGLOBALS;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbPath = @import("org/allbinary/logic/io/path/AbPath.zig").AbPath;
const AbPathData = @import("org/allbinary/logic/io/path/AbPathData.zig").AbPathData;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TransformInfoHttp = @import("org/allbinary/logic/visual/transform/info/TransformInfoHttp.zig").TransformInfoHttp;
const TransformInfoHttpStoreInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoHttpStoreInterface.zig").TransformInfoHttpStoreInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TransformInfoHttpStore = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore";
    pub const java_interfaces = .{ TransformInfoHttpStoreInterface };
    base: TransformInfoHttp = undefined,
    logUtil: ?*LogUtil = null,
    // Implements TransformInfoHttpStoreInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }
    

    pub fn create2(propertiesHashMap: ?*HashMap, pageContext: ?*PageContext) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(propertiesHashMap, pageContext);
        return this;
    }

    pub fn jinit2(this: *Self, propertiesHashMap: ?*HashMap, pageContext: ?*PageContext) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ propertiesHashMap, pageContext, true });
        this.initFields();
        if (Inheritance.call((jclinit_N66111: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66111 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ String.plus(String.literal("Properties HashMap: "), Object.toString(Object.of(propertiesHashMap))), this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        Inheritance.bindOverrides(this);
    }
    

    pub fn create3__HashMap_HashMap_PageContext(databaseHashMap: ?*HashMap, propertiesHashMap: ?*HashMap, pageContext: ?*PageContext) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3__HashMap_HashMap_PageContext(databaseHashMap, propertiesHashMap, pageContext);
        return this;
    }

    pub fn jinit3__HashMap_HashMap_PageContext(this: *Self, databaseHashMap: ?*HashMap, propertiesHashMap: ?*HashMap, pageContext: ?*PageContext) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ databaseHashMap, propertiesHashMap, pageContext });
        this.initFields();
        if (Inheritance.call((jclinit_N66352: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66352 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            const stringBuffer: ?*StringMaker = StringMaker.create();
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Database HashMap: ") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(databaseHashMap)) });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\nProperties HashMap: ") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(propertiesHashMap)) });
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), this, String.literal("Constructor(HashMap, HashMap , PageContext)") });
        }
        _ = Inheritance.call(this, "setStoreName", .{ Inheritance.cast(?*String, Inheritance.call(databaseHashMap.?, "get", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").* })) });
        Inheritance.bindOverrides(this);
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create3__StoreFrontInterface_HashMap_PageContext(storeFrontInterface: ?*StoreFrontInterface, propertiesHashMap: ?*HashMap, pageContext: ?*PageContext) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3__StoreFrontInterface_HashMap_PageContext(storeFrontInterface, propertiesHashMap, pageContext);
        return this;
    }

    pub fn jinit3__StoreFrontInterface_HashMap_PageContext(this: *Self, storeFrontInterface: ?*StoreFrontInterface, propertiesHashMap: ?*HashMap, pageContext: ?*PageContext) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ propertiesHashMap, pageContext });
        this.initFields();
        if (Inheritance.call((jclinit_N66822: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66822 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ String.plus(String.literal("Properties HashMap: "), Object.toString(Object.of(propertiesHashMap))), this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        _ = Inheritance.call(this, "setStoreName", .{ Inheritance.receiver(storeFrontInterface.?, "getName").getName() });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getPath(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ URLGLOBALS.getMainPath() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(FREEBLISKET_PATH_GLOBALS.getInstance().?, "XSLPATH").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.getStoreName() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(AbPathData.getInstance().?, "SEPARATOR").* });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    // throws Exception
    pub fn getTemplateFilePath(self: *Self) ?*AbPath {
        return Inheritance.callStatic(AbPath, "create2", .{ self.getPath(), Inheritance.receiver(self, "getTemplateFile").getTemplateFile() });
    }
    

    // throws Exception
    pub fn getObjectConfigFilePath(self: *Self) ?*AbPath {
        return Inheritance.callStatic(AbPath, "create2", .{ self.getPath(), Inheritance.receiver(self, "getObjectConfigFile").getObjectConfigFile() });
    }
    

    // throws Exception
    pub fn getDataFilePath(self: *Self) ?*AbPath {
        return Inheritance.callStatic(AbPath, "create2", .{ self.getPath(), Inheritance.receiver(self, "getDataFile").getDataFile() });
    }
    

    pub fn setStoreName(self: *Self, value: ?*String) void {
        _ = Inheritance.callSuper(&self.base, "setStoreName", .{ value });
    }
    

    pub fn getStoreName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "getStoreName").getStoreName());
    }
};

