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
// package org.allbinary.graphics.displayable

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;

pub const GameTickDisplayInfoSingleton = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    displayInfoSingleton: ?*DisplayInfoSingleton = null,
    lastWidth: i32 = 0,
    lastHeight: i32 = 0,
    lastHalfWidth: i32 = 0,
    lastHalfHeight: i32 = 0,
    var instance: ?*GameTickDisplayInfoSingleton = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GameTickDisplayInfoSingleton.create();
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
        this.displayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
        this.lastWidth = Inheritance.call(this.displayInfoSingleton.?, "getLastWidth", .{  });
        this.lastHeight = Inheritance.call(this.displayInfoSingleton.?, "getLastHeight", .{  });
        this.lastHalfWidth = Inheritance.call(this.displayInfoSingleton.?, "getLastHalfWidth", .{  });
        this.lastHalfHeight = Inheritance.call(this.displayInfoSingleton.?, "getLastHalfHeight", .{  });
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
    

    pub fn getInstance() ?*GameTickDisplayInfoSingleton {
        Self.jclinit();
        return Inheritance.upcast(?*GameTickDisplayInfoSingleton, Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.instance));
    }
    

    pub fn update(self: *Self) void {
        self.lastWidth = Inheritance.call(self.displayInfoSingleton.?, "getLastWidth", .{  });
        self.lastHeight = Inheritance.call(self.displayInfoSingleton.?, "getLastHeight", .{  });
        self.lastHalfWidth = Inheritance.call(self.displayInfoSingleton.?, "getLastHalfWidth", .{  });
        self.lastHalfHeight = Inheritance.call(self.displayInfoSingleton.?, "getLastHalfHeight", .{  });
    }
    

    pub fn getLastWidth(self: *Self) i32 {
        return self.lastWidth;
    }
    

    pub fn getLastHeight(self: *Self) i32 {
        return self.lastHeight;
    }
    

    pub fn getLastHalfWidth(self: *Self) i32 {
        return self.lastHalfWidth;
    }
    

    pub fn getLastHalfHeight(self: *Self) i32 {
        return self.lastHalfHeight;
    }
};

