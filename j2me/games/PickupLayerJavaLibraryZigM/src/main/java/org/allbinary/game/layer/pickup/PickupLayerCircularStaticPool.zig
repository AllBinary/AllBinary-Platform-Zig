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
// package org.allbinary.game.layer.pickup

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryLayerCircularPool = @import("org/allbinary/layer/AllBinaryLayerCircularPool.zig").AllBinaryLayerCircularPool;
const PickedUpLayerInterface = @import("org/allbinary/game/layer/pickup/PickedUpLayerInterface.zig").PickedUpLayerInterface;
const PickedUpLayerInterfaceFactoryInterface = @import("org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactoryInterface.zig").PickedUpLayerInterfaceFactoryInterface;
const PickupLayer = @import("org/allbinary/game/layer/pickup/PickupLayer.zig").PickupLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PickupLayerCircularStaticPool = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool";
    base: AllBinaryLayerCircularPool = undefined,
    var SINGLETON: ?*PickupLayerCircularStaticPool = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = PickupLayerCircularStaticPool.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(AllBinaryLayerCircularPool);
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
    

    pub fn getInstance() ?*PickupLayerCircularStaticPool {
        Self.jclinit();
        return Inheritance.upcast(?*PickupLayerCircularStaticPool, Inheritance.upcast(?*PickupLayerCircularStaticPool, PickupLayerCircularStaticPool.SINGLETON));
    }
    

    // throws Exception
    pub fn getInstanceXYZ(self: *Self, pickedUpLayerInterfaceFactoryInterface: ?*PickedUpLayerInterfaceFactoryInterface, x: i32, y: i32, z: i32) ?*PickedUpLayerInterface {
        const pickupLayer: ?*PickupLayer = Inheritance.upcast(?*PickupLayer, Inheritance.cast(?*PickupLayer, Inheritance.receiver(self, "getNextInstance").getNextInstance()));
        _ = Inheritance.call(pickupLayer.?, "initXYZ", .{ x, y, z });
        _ = Inheritance.call(pickupLayer.?, "init", .{ pickedUpLayerInterfaceFactoryInterface, pickedUpLayerInterfaceFactoryInterface.?.getAnimationInterface() });
        return Inheritance.upcast(?*PickedUpLayerInterface, Inheritance.upcast(?*PickedUpLayerInterface, pickupLayer));
    }
};

