// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.logic.system.security.crypt.jcehelper

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BaseSecretComposite = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.security.crypt.jcehelper.BaseSecretComposite";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    pub var NULL_SECRET_COMPOSITE: ?*BaseSecretComposite = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_SECRET_COMPOSITE = BaseSecretComposite.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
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
    

    // throws Exception
    pub fn encrypt(self: *Self, array: []i8) []i8 {
        _ = array;
        _ = &self;
        return Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_BYTE_ARRAY").*;
    }
    

    // throws Exception
    pub fn decrypt(self: *Self, array: []i8) []i8 {
        _ = array;
        _ = &self;
        return Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_BYTE_ARRAY").*;
    }
};

