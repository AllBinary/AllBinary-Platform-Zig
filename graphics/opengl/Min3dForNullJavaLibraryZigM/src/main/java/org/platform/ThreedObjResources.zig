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
// package org.platform

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;

pub const ThreedObjResources = struct {
    const Self = @This();
    pub const java_name = "org.platform.ThreedObjResources";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    hashtable: ?*ABHashtable = null,
    var instance: ?*ThreedObjResources = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ThreedObjResources.create();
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
        this.hashtable = Inheritance.upcast(?*ABHashtable, Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }));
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
    

    pub fn getInstance() ?*ThreedObjResources {
        Self.jclinit();
        return Inheritance.upcast(?*ThreedObjResources, Inheritance.upcast(?*ThreedObjResources, ThreedObjResources.instance));
    }
    

    pub fn get(self: *Self, resourceName: ?*String) ?*String {
        const resourceName2: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.hashtable.?, "get", .{ resourceName })));
        if (!Object.isNull(resourceName2)) {
            return Inheritance.upcast(?*String, resourceName2);
        }
        return Inheritance.upcast(?*String, resourceName);
    }
};

