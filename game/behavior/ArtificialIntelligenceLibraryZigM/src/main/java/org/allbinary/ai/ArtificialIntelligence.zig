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
// package org.allbinary.ai

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const ArtificialIntelligenceInterface = @import("org/allbinary/ai/ArtificialIntelligenceInterface.zig").ArtificialIntelligenceInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ArtificialIntelligence = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.ai.ArtificialIntelligence";
    pub const java_virtual = true;
    pub const java_interfaces = .{ ArtificialIntelligenceInterface };
    jdynamic: ?Object = null,
    // Implements ArtificialIntelligenceInterface
    pub const AI_ID: i32 = 2;
    var instance: ?*ArtificialIntelligence = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ArtificialIntelligence.create();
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
    

    pub fn getInstance() ?*ArtificialIntelligence {
        Self.jclinit();
        return Inheritance.upcast(?*ArtificialIntelligence, Inheritance.upcast(?*ArtificialIntelligence, ArtificialIntelligence.instance));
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
    }
    

    // throws Exception
    pub fn processAI(self: *Self, layerManager: ?*AllBinaryLayerManager) void {
        _ = layerManager;
        _ = &self;
    }
    

    pub fn getId(self: *Self) i32 {
        _ = &self;
        return 1;
    }
};

