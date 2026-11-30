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
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const SelectedRTSLayersPlayerGameInput = @import("org/allbinary/game/input/SelectedRTSLayersPlayerGameInput.zig").SelectedRTSLayersPlayerGameInput;

pub const SelectedRTSLayersPlayerGameInputProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.SelectedRTSLayersPlayerGameInputProcessor";
    base: GameInputProcessor = undefined,
    selectedRTSLayersPlayerGameInput: ?*SelectedRTSLayersPlayerGameInput = null,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(selectedRTSLayersPlayerGameInput: ?*SelectedRTSLayersPlayerGameInput) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(selectedRTSLayersPlayerGameInput);
        return this;
    }

    pub fn jinit1(this: *Self, selectedRTSLayersPlayerGameInput: ?*SelectedRTSLayersPlayerGameInput) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput;
        Inheritance.bindOverrides(this);
    }
};

