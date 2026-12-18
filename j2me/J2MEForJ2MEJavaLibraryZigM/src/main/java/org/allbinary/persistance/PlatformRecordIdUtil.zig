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
// package org.allbinary.persistance

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;

pub const PlatformRecordIdUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.persistance.PlatformRecordIdUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    PLATFORM_SHORT_NAME: ?*String = null,
    var instance: ?*PlatformRecordIdUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = PlatformRecordIdUtil.create();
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
        this.PLATFORM_SHORT_NAME = String.literal("JME");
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
    

    pub fn getInstance() ?*PlatformRecordIdUtil {
        Self.jclinit();
        return Inheritance.upcast(?*PlatformRecordIdUtil, Inheritance.upcast(?*PlatformRecordIdUtil, PlatformRecordIdUtil.instance));
    }
    

    pub fn getRecordId(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, baseRecordId: ?*String) ?*String {
        return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.call(abeClientInformation.?, "toShortString", .{  }) }).?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "UNDERSCORE").* }).?, "append", .{ self.PLATFORM_SHORT_NAME }).?, "append", .{ baseRecordId }))));
    }
};

