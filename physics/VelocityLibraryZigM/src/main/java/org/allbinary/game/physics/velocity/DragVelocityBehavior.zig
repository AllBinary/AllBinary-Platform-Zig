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
// package org.allbinary.game.physics.velocity

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicDecimal = @import("org/allbinary/logic/math/BasicDecimal.zig").BasicDecimal;
const BasicVelocityProperties = @import("org/allbinary/game/physics/velocity/BasicVelocityProperties.zig").BasicVelocityProperties;
const VelocityBehaviorBase = @import("org/allbinary/game/physics/velocity/VelocityBehaviorBase.zig").VelocityBehaviorBase;

pub const DragVelocityBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.physics.velocity.DragVelocityBehavior";
    base: VelocityBehaviorBase = undefined,
    pub var instance: ?*DragVelocityBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = DragVelocityBehavior.create();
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
        Inheritance.clinit(VelocityBehaviorBase);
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn reduce(self: *Self, velocityProperties: ?*BasicVelocityProperties, nominator: i32, denominator: i32) void {
        _ = &self;
        if (Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityXBasicDecimalP", .{  }).?, "getUnscaled", .{  }) != 0) {
            const basicDecimal: ?*BasicDecimal = Inheritance.upcast(?*BasicDecimal, Inheritance.call(velocityProperties.?, "getVelocityXBasicDecimalP", .{  }));
            _ = Inheritance.call(basicDecimal.?, "multiplyint", .{ nominator });
            _ = Inheritance.call(basicDecimal.?, "divideint", .{ denominator });
        }
        if (Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityYBasicDecimalP", .{  }).?, "getUnscaled", .{  }) != 0) {
            const basicDecimal: ?*BasicDecimal = Inheritance.upcast(?*BasicDecimal, Inheritance.call(velocityProperties.?, "getVelocityYBasicDecimalP", .{  }));
            _ = Inheritance.call(basicDecimal.?, "multiplyint", .{ nominator });
            _ = Inheritance.call(basicDecimal.?, "divideint", .{ denominator });
        }
    }
    

    pub fn reduceX(self: *Self, velocityProperties: ?*BasicVelocityProperties, nominator: i32, denominator: i32) void {
        _ = &self;
        const basicDecimal: ?*BasicDecimal = Inheritance.upcast(?*BasicDecimal, Inheritance.call(velocityProperties.?, "getVelocityXBasicDecimalP", .{  }));
        if (Inheritance.call(basicDecimal.?, "getUnscaled", .{  }) != 0) {
            _ = Inheritance.call(basicDecimal.?, "multiplyint", .{ nominator });
            _ = Inheritance.call(basicDecimal.?, "divideint", .{ denominator });
        }
    }
    

    pub fn reduceY(self: *Self, velocityProperties: ?*BasicVelocityProperties, nominator: i32, denominator: i32) void {
        _ = &self;
        if (Inheritance.call(Inheritance.call(velocityProperties.?, "getVelocityYBasicDecimalP", .{  }).?, "getUnscaled", .{  }) != 0) {
            const basicDecimal: ?*BasicDecimal = Inheritance.upcast(?*BasicDecimal, Inheritance.call(velocityProperties.?, "getVelocityYBasicDecimalP", .{  }));
            _ = Inheritance.call(basicDecimal.?, "multiplyint", .{ nominator });
            _ = Inheritance.call(basicDecimal.?, "divideint", .{ denominator });
        }
    }
};

