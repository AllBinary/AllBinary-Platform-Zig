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
// package org.allbinary.business.advertisement

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameAdState = @import("org/allbinary/game/GameAdState.zig").GameAdState;
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;
const GameAdStateFactory = @import("org/allbinary/business/advertisement/GameAdStateFactory.zig").GameAdStateFactory;

pub const BottomLimiter = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.advertisement.BottomLimiter";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    bottom: i32 = 0,
    deltaY: i32 = 0,
    lower: i32 = 0,
    higher: i32 = 0,
    var instance: ?*BottomLimiter = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = BottomLimiter.create();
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
        this.bottom = 0;
        this.deltaY = 0;
        this.lower = 0;
        this.higher = 0;
    }
    

    pub fn getInstance() ?*BottomLimiter {
        Self.jclinit();
        return Inheritance.upcast(?*BottomLimiter, Inheritance.upcast(?*BottomLimiter, BottomLimiter.instance));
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
    

    pub fn init(self: *Self, lower: i32, higher: i32) void {
        self.lower = lower;
        self.higher = higher;
    }
    

    pub fn update(self: *Self) void {
        const displayInfo: ?*DisplayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
        const gameAdState: ?*GameAdState = Inheritance.upcast(?*GameAdState, Inheritance.call(GameAdStateFactory.getInstance().?, "getCurrentInstance", .{  }));
        if (Inheritance.call(gameAdState.?, "isShowingAt", .{  })) {
            self.deltaY = self.higher;
        } else {
            self.deltaY = self.lower;
        }
        self.bottom = Inheritance.arithmetic(.subtract, Inheritance.call(displayInfo.?, "getLastHeight", .{  }), self.deltaY);
    }
    

    pub fn getDeltaY(self: *Self) i32 {
        return self.deltaY;
    }
    

    pub fn getBottom(self: *Self) i32 {
        return self.bottom;
    }
};

