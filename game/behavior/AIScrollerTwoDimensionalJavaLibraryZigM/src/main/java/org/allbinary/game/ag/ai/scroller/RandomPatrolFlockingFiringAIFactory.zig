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
// package org.allbinary.game.ag.ai.scroller

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArtificialIntelligenceInterface = @import("org/allbinary/ai/ArtificialIntelligenceInterface.zig").ArtificialIntelligenceInterface;
const ArrayAI = @import("org/allbinary/game/ag/ai/ArrayAI.zig").ArrayAI;
const ArtificialIntelligenceInterfaceFactoryInterface = @import("org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterface.zig").ArtificialIntelligenceInterfaceFactoryInterface;
const GameInput = @import("org/allbinary/game/input/GameInput.zig").GameInput;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const RandomPatrolAI = @import("org/allbinary/game/ag/ai/scroller/RandomPatrolAI.zig").RandomPatrolAI;
const TimedFireAI = @import("org/allbinary/game/ag/ai/scroller/TimedFireAI.zig").TimedFireAI;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const RandomPatrolFlockingFiringAIFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.scroller.RandomPatrolFlockingFiringAIFactory";
    pub const java_virtual = true;
    pub const java_interfaces = .{ ArtificialIntelligenceInterfaceFactoryInterface };
    jdynamic: ?Object = null,
    // Implements ArtificialIntelligenceInterfaceFactoryInterface

    pub fn create() *Self {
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
    pub fn getInstance(self: *Self, hashtable: ?*ABHashtable, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) ?*ArtificialIntelligenceInterface {
        _ = &self;
        const artificialIntelligenceInterface: []?*ArtificialIntelligenceInterface = array_N65800: { const array_N65800_array = Inheritance.allocateArray(?*ArtificialIntelligenceInterface, @intCast(2)) catch unreachable; @memset(array_N65800_array, null); break :array_N65800 array_N65800_array; };
        artificialIntelligenceInterface[@intCast(0)] = Inheritance.upcast(@TypeOf(artificialIntelligenceInterface[@intCast(0)]), Inheritance.callStatic(RandomPatrolAI, "create3", .{ hashtable, ownerLayerInterface, gameInput }));
        artificialIntelligenceInterface[@intCast(1)] = Inheritance.upcast(@TypeOf(artificialIntelligenceInterface[@intCast(1)]), Inheritance.callStatic(TimedFireAI, "create3", .{ 1800, ownerLayerInterface, gameInput }));
        return Inheritance.upcast(?*ArtificialIntelligenceInterface, Inheritance.callStatic(ArrayAI, "create3", .{ artificialIntelligenceInterface, ownerLayerInterface, gameInput }));
    }
};

