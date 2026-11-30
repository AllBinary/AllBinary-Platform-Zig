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
// package org.allbinary.game.layer.special

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const CollidableDestroyableDamageableLayer = @import("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.zig").CollidableDestroyableDamageableLayer;
const SpecialGameInputProcessor = @import("org/allbinary/game/layer/special/SpecialGameInputProcessor.zig").SpecialGameInputProcessor;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const SpecialAnalogRightGameInputProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor";
    base: SpecialGameInputProcessor = undefined,
    

    pub fn create1(collidableDestroyableDamageableLayer: ?*CollidableDestroyableDamageableLayer) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(collidableDestroyableDamageableLayer);
        return this;
    }

    pub fn jinit1(this: *Self, collidableDestroyableDamageableLayer: ?*CollidableDestroyableDamageableLayer) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ collidableDestroyableDamageableLayer });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processAnalog(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent, xAnalogValue: i32) void {
        _ = allbinaryLayerManager;
        _ = gameKeyEvent;
        _ = Inheritance.call(Inheritance.fieldPointer(self, "collidableDestroyableDamageableLayer").*.?, "rightAnalog", .{ xAnalogValue });
    }
};

