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
// package org.allbinary.game.ag.layer.pickup.health

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const FeaturedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.zig").FeaturedAnimationInterfaceFactoryInterfaceFactory;
const CountedPickedUpLayerInterfaceFactory = @import("org/allbinary/game/layer/pickup/CountedPickedUpLayerInterfaceFactory.zig").CountedPickedUpLayerInterfaceFactory;
const IconLayerFactory = @import("org/allbinary/game/layer/pickup/IconLayerFactory.zig").IconLayerFactory;
const PickedUpLayerInterfaceFactory = @import("org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactory.zig").PickedUpLayerInterfaceFactory;
const PickedUpLayerInterfaceFactoryInterface = @import("org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactoryInterface.zig").PickedUpLayerInterfaceFactoryInterface;
const PickedUpLayerTypeFactory = @import("org/allbinary/game/layer/pickup/PickedUpLayerTypeFactory.zig").PickedUpLayerTypeFactory;
const PickupProcessorInterface = @import("org/allbinary/game/layer/pickup/PickupProcessorInterface.zig").PickupProcessorInterface;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const HealLayerCircularStaticPool = @import("org/allbinary/game/ag/layer/pickup/health/HealLayerCircularStaticPool.zig").HealLayerCircularStaticPool;
const HealLayerFactory = @import("org/allbinary/game/ag/layer/pickup/health/HealLayerFactory.zig").HealLayerFactory;
const HealthResources = @import("org/allbinary/game/ag/layer/pickup/health/HealthResources.zig").HealthResources;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const HealPickedUpLayerInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.layer.pickup.health.HealPickedUpLayerInterfaceFactory";
    pub const java_interfaces = .{ PickupProcessorInterface };
    base: PickedUpLayerInterfaceFactory = undefined,
    pool: ?*HealLayerCircularStaticPool = null,
    // Implements PickupProcessorInterface
    var pickedUpLayerInterfaceFactoryInterface: ?*PickedUpLayerInterfaceFactoryInterface = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        pickedUpLayerInterfaceFactoryInterface = Inheritance.upcast(?*PickedUpLayerInterfaceFactoryInterface, (jclinit_N65899: { Inheritance.clinit(CountedPickedUpLayerInterfaceFactory); break :jclinit_N65899 Inheritance.Declaring(CountedPickedUpLayerInterfaceFactory, "NULL_COUNTED_PICKUP_LAYER_FACTORY").NULL_COUNTED_PICKUP_LAYER_FACTORY; }));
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
        Inheritance.clinit(PickedUpLayerInterfaceFactory);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.pool = Inheritance.callStatic(HealLayerCircularStaticPool, "create2", .{ HealLayerFactory.create(), 1 });
    }
    

    // throws Exception
    pub fn init() void {
        Self.jclinit();
        HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = Inheritance.upcast(@TypeOf(HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface), HealPickedUpLayerInterfaceFactory.create());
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
        Inheritance.construct(&this.base, "create3", .{ Inheritance.fieldPointer(PickedUpLayerTypeFactory.getInstance().?, "HEAL").*, Inheritance.callStatic(IconLayerFactory, "getInstance", .{ Inheritance.call(Inheritance.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().?, "get", .{ Inheritance.fieldPointer(HealthResources.getInstance().?, "RESOURCE").* }).?, "getInstance", .{ 0 }), 10, 10 }), Inheritance.call(Inheritance.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().?, "get", .{ Inheritance.fieldPointer(HealthResources.getInstance().?, "RESOURCE").* }).?, "getInstance", .{ 0 }) });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getTotal(self: *Self) i32 {
        _ = &self;
        return 1;
    }
    

    pub fn getInstance() ?*PickedUpLayerInterfaceFactoryInterface {
        Self.jclinit();
        return Inheritance.upcast(?*PickedUpLayerInterfaceFactoryInterface, Inheritance.upcast(?*PickedUpLayerInterfaceFactoryInterface, HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface));
    }
    

    // throws Exception
    pub fn process(self: *Self, sourceLayerInterface: ?*AllBinaryLayer) void {
        _ = Inheritance.call(self.pool.?, "visit", .{ sourceLayerInterface });
    }
};

