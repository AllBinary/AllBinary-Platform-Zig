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
// package org.allbinary.game.ag.ai.tactical

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArtificialIntelligenceInterface = @import("org/allbinary/ai/ArtificialIntelligenceInterface.zig").ArtificialIntelligenceInterface;
const ArtificialIntelligenceInterfaceFactoryInterface = @import("org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterface.zig").ArtificialIntelligenceInterfaceFactoryInterface;
const BasicAI = @import("org/allbinary/game/ai/BasicAI.zig").BasicAI;
const InputProbability = @import("org/allbinary/game/ag/ai/InputProbability.zig").InputProbability;
const GameInput = @import("org/allbinary/game/input/GameInput.zig").GameInput;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const Visitor = @import("org/allbinary/logic/util/visitor/Visitor.zig").Visitor;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const BasicRandomAI = @import("org/allbinary/game/ag/ai/tactical/BasicRandomAI.zig").BasicRandomAI;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicRandomAIFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.tactical.BasicRandomAIFactory";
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
        const visitor: ?*Visitor = Inheritance.upcast(?*Visitor, Inheritance.cast(?*Visitor, Inheritance.call(hashtable.?, "get", .{ Inheritance.cast(?Object, (jclinit_N65881: { Inheritance.clinit(BasicAI); break :jclinit_N65881 Inheritance.Declaring(BasicAI, "AI_VISITOR").AI_VISITOR; })) })));
        if (Object.isNull(visitor)) {
            std.debug.panic("java.lang.Exception: {s}", .{String.text(String.literal("No Visitor Provided"))});
        }
        const inputProbability: ?*InputProbability = Inheritance.upcast(?*InputProbability, Inheritance.cast(?*InputProbability, Inheritance.call(hashtable.?, "get", .{ Inheritance.cast(?Object, (jclinit_N66024: { Inheritance.clinit(InputProbability); break :jclinit_N66024 Inheritance.Declaring(InputProbability, "INPUT_PROBABILITY").INPUT_PROBABILITY; })) })));
        return Inheritance.upcast(?*ArtificialIntelligenceInterface, Inheritance.callStatic(BasicRandomAI, "create4", .{ ownerLayerInterface, gameInput, inputProbability, visitor }));
    }
};

