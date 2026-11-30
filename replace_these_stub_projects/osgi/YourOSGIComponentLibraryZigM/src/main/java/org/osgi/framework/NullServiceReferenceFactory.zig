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
// package org.osgi.framework

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NullServiceReference = @import("org/osgi/framework/NullServiceReference.zig").NullServiceReference;

pub const NullServiceReferenceFactory = struct {
    const Self = @This();
    pub const java_name = "org.osgi.framework.NullServiceReferenceFactory";
    NULL_SERVICE_REFERENCE: ?*NullServiceReference = null,
    var instance: ?*NullServiceReferenceFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = NullServiceReferenceFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.NULL_SERVICE_REFERENCE = NullServiceReference.create();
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
    

    pub fn getInstance() ?*NullServiceReferenceFactory {
        Self.jclinit();
        return Inheritance.upcast(?*NullServiceReferenceFactory, Inheritance.upcast(?*NullServiceReferenceFactory, NullServiceReferenceFactory.instance));
    }
};

