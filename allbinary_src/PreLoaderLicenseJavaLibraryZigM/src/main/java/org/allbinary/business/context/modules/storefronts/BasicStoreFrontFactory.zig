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
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const BasicStoreFrontInterface = @import("org/allbinary/business/context/modules/storefronts/BasicStoreFrontInterface.zig").BasicStoreFrontInterface;
const BasicStoreFrontsEntity = @import("org/allbinary/business/context/modules/storefronts/BasicStoreFrontsEntity.zig").BasicStoreFrontsEntity;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicStoreFrontFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.context.modules.storefronts.BasicStoreFrontFactory";
    logUtil: ?*LogUtil = null,
    var instance: ?*BasicStoreFrontFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = BasicStoreFrontFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }
    

    pub fn getInstance() ?*BasicStoreFrontFactory {
        Self.jclinit();
        return Inheritance.upcast(?*BasicStoreFrontFactory, Inheritance.upcast(?*BasicStoreFrontFactory, BasicStoreFrontFactory.instance));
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
    

    // throws Exception
    pub fn getInstance1(self: *Self, storeName: ?*String) ?*BasicStoreFrontInterface {
        _ = &self;
        { // try
            const storeFronts: ?*BasicStoreFrontsEntity = BasicStoreFrontsEntity.create();
            return Inheritance.upcast(?*BasicStoreFrontInterface, Inheritance.call(storeFronts.?, "getStoreFrontInterface", .{ storeName }));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66027: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66027 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "FACTORYERROR").* })) {
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
//             }
//             return null;
    }
};

