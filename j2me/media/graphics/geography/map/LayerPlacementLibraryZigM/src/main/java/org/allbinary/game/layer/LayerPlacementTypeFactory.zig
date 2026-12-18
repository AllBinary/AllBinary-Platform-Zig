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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DirectionFactory = @import("org/allbinary/direction/DirectionFactory.zig").DirectionFactory;
const LayerPlacementType = @import("org/allbinary/game/layer/LayerPlacementType.zig").LayerPlacementType;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const LayerPlacementTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.LayerPlacementTypeFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    MAP: ?*LayerPlacementType = null,
    LEFT: ?*LayerPlacementType = null,
    DOWN: ?*LayerPlacementType = null,
    UP: ?*LayerPlacementType = null,
    RIGHT: ?*LayerPlacementType = null,
    var instance: ?*LayerPlacementTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = LayerPlacementTypeFactory.create();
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
        this.MAP = Inheritance.callStatic(LayerPlacementType, "create1", .{ @as(i32, std.math.maxInt(i32)) });
        this.LEFT = Inheritance.callStatic(LayerPlacementType, "create1", .{ Inheritance.call(DirectionFactory.getInstance().?.LEFT.?, "getValue", .{  }) });
        this.DOWN = Inheritance.callStatic(LayerPlacementType, "create1", .{ Inheritance.call(DirectionFactory.getInstance().?.DOWN.?, "getValue", .{  }) });
        this.UP = Inheritance.callStatic(LayerPlacementType, "create1", .{ Inheritance.call(DirectionFactory.getInstance().?.UP.?, "getValue", .{  }) });
        this.RIGHT = Inheritance.callStatic(LayerPlacementType, "create1", .{ Inheritance.call(DirectionFactory.getInstance().?.RIGHT.?, "getValue", .{  }) });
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
    

    pub fn getInstance() ?*LayerPlacementTypeFactory {
        Self.jclinit();
        return Inheritance.upcast(?*LayerPlacementTypeFactory, Inheritance.upcast(?*LayerPlacementTypeFactory, LayerPlacementTypeFactory.instance));
    }
};

