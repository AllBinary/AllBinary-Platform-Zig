// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary.logic.communication.log.config.type

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogConfigType = @import("org/allbinary/logic/communication/log/config/type/LogConfigType.zig").LogConfigType;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;

pub const LogConfigTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    NO_DESCRIPTION: ?*String = null,
    OS: ?*LogConfigType = null,
    FACTORYERROR: ?*LogConfigType = null,
    var instance: ?*LogConfigTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = LogConfigTypeFactory.create();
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
        this.NO_DESCRIPTION = String.literal("No Description");
        this.OS = Inheritance.callStatic(LogConfigType, "create2", .{ String.literal("Operating System"), this.NO_DESCRIPTION });
        this.FACTORYERROR = Inheritance.callStatic(LogConfigType, "create2", .{ String.literal("Factory Error"), this.NO_DESCRIPTION });
    }
    

    pub fn getInstance() ?*LogConfigTypeFactory {
        Self.jclinit();
        return Inheritance.upcast(?*LogConfigTypeFactory, Inheritance.upcast(?*LogConfigTypeFactory, LogConfigTypeFactory.instance));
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
        _ = Inheritance.call((jclinit_N65891: { Inheritance.clinit(LogConfigTypes); break :jclinit_N65891 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "add", .{ this.OS });
        _ = Inheritance.call((jclinit_N65930: { Inheritance.clinit(LogConfigTypes); break :jclinit_N65930 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "add", .{ this.FACTORYERROR });
    }
};

