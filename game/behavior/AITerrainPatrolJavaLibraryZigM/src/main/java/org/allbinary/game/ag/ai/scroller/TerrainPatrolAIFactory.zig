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
const ArtificialIntelligenceInterfaceFactoryInterface = @import("org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterface.zig").ArtificialIntelligenceInterfaceFactoryInterface;
const GameInput = @import("org/allbinary/game/input/GameInput.zig").GameInput;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const BasePatrolAI = @import("org/allbinary/game/ag/ai/scroller/BasePatrolAI.zig").BasePatrolAI;
const TerrainPatrolAI = @import("org/allbinary/game/ag/ai/scroller/TerrainPatrolAI.zig").TerrainPatrolAI;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TerrainPatrolAIFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.scroller.TerrainPatrolAIFactory";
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
        _ = Inheritance.call(hashtable.?, "put", .{ (jclinit_N65797: { Inheritance.clinit(BasePatrolAI); break :jclinit_N65797 Inheritance.Declaring(BasePatrolAI, "MAX_DISTANCE").MAX_DISTANCE; }), Inheritance.call(SmallIntegerSingletonFactory.getInstance().?, "getAt", .{ 220 }) });
        return Inheritance.upcast(?*ArtificialIntelligenceInterface, Inheritance.callStatic(TerrainPatrolAI, "create3", .{ hashtable, ownerLayerInterface, gameInput }));
    }
};

