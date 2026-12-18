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
// package org.allbinary.logic.system.security.licensing

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LockableFeature = @import("org/allbinary/logic/system/security/licensing/LockableFeature.zig").LockableFeature;

pub const InApplicationPurchaseFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*InApplicationPurchaseFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = InApplicationPurchaseFactory.create();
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
    

    pub fn getInstance() ?*InApplicationPurchaseFactory {
        Self.jclinit();
        return Inheritance.upcast(?*InApplicationPurchaseFactory, Inheritance.upcast(?*InApplicationPurchaseFactory, InApplicationPurchaseFactory.instance));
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
    }
    

    pub fn init(self: *Self, anyType: ?Object, stateObject: ?Object) void {
        _ = anyType;
        _ = stateObject;
        _ = &self;
    }
    

    pub fn onCreate(self: *Self, anyType: ?Object, stateObject: ?Object) void {
        _ = anyType;
        _ = stateObject;
        _ = &self;
    }
    

    pub fn onStart(self: *Self) void {
        _ = &self;
    }
    

    pub fn onResult(self: *Self, requestCode: i32, resultCode: i32, data: ?Object) void {
        _ = requestCode;
        _ = resultCode;
        _ = data;
        _ = &self;
    }
    

    pub fn onSaveState(self: *Self, anyType: ?Object) void {
        _ = anyType;
        _ = &self;
    }
    

    pub fn onStop(self: *Self) void {
        _ = &self;
    }
    

    pub fn onDestroy(self: *Self) void {
        _ = &self;
    }
    

    pub fn purchase(self: *Self, lockableFeature: ?*LockableFeature) void {
        _ = lockableFeature;
        _ = &self;
    }
    

    pub fn isPurchased(self: *Self, lockableFeature: ?*LockableFeature) bool {
        _ = lockableFeature;
        _ = &self;
        return false;
    }
    

    pub fn add(self: *Self, lockableFeature: ?*LockableFeature) void {
        _ = lockableFeature;
        _ = &self;
    }
    

    pub fn getUserName(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
    }
    

    pub fn isEnabled(self: *Self) bool {
        _ = &self;
        return false;
    }
};

