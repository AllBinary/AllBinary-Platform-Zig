// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const SelectedRTSLayersPlayerGameInput = @import("org/allbinary/game/input/SelectedRTSLayersPlayerGameInput.zig").SelectedRTSLayersPlayerGameInput;
const SelectedRTSLayersPlayerGameInputProcessor = @import("org/allbinary/game/input/SelectedRTSLayersPlayerGameInputProcessor.zig").SelectedRTSLayersPlayerGameInputProcessor;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const SelectedRTSLayersPlayerDowngradeGameInputProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.SelectedRTSLayersPlayerDowngradeGameInputProcessor";
    base: SelectedRTSLayersPlayerGameInputProcessor = undefined,
    

    pub fn create1(selectedRTSLayersPlayerGameInput: ?*SelectedRTSLayersPlayerGameInput) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(selectedRTSLayersPlayerGameInput);
        return this;
    }

    pub fn jinit1(this: *Self, selectedRTSLayersPlayerGameInput: ?*SelectedRTSLayersPlayerGameInput) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ selectedRTSLayersPlayerGameInput });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processEvent(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
        _ = allbinaryLayerManager;
        _ = gameKeyEvent;
        _ = Inheritance.receiver(Inheritance.fieldPointer(self, "selectedRTSLayersPlayerGameInput").*.?, "downgrade").downgrade();
    }
};

