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
// package org.allbinary.android.input.motion

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnalogLocationInput = @import("org/allbinary/game/input/analog/AnalogLocationInput.zig").AnalogLocationInput;
const AnalogLocationInputFactory = @import("org/allbinary/game/input/analog/AnalogLocationInputFactory.zig").AnalogLocationInputFactory;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const AnalogControllerVisitor = @import("org/allbinary/android/input/motion/AnalogControllerVisitor.zig").AnalogControllerVisitor;
const AnalogLocationInputProcessor = @import("org/allbinary/android/input/motion/AnalogLocationInputProcessor.zig").AnalogLocationInputProcessor;

pub const SingleAnalogControllerVisitor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.android.input.motion.SingleAnalogControllerVisitor";
    base: AnalogControllerVisitor = undefined,
    playerInputId: i32 = 0,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(playerInputId: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(playerInputId);
        return this;
    }

    pub fn jinit1(this: *Self, playerInputId: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.playerInputId = playerInputId;
        Inheritance.bindOverrides(this);
    }
    

    pub fn process(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager, analogLocationInputProcessor: ?*AnalogLocationInputProcessor) void {
        const analogLocationInput: ?*AnalogLocationInput = Inheritance.upcast(?*AnalogLocationInput, Inheritance.call(AnalogLocationInputFactory.getInstance().?, "getInstanceForPlayer", .{ self.playerInputId }));
        _ = Inheritance.call(analogLocationInputProcessor.?, "process", .{ allbinaryLayerManager, analogLocationInput });
    }
};

