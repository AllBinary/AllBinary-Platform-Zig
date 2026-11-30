// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot  
// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const NullPathFindingLayer = @import("org/allbinary/game/layer/NullPathFindingLayer.zig").NullPathFindingLayer;
const PathFindingLayerInterface = @import("org/allbinary/game/layer/PathFindingLayerInterface.zig").PathFindingLayerInterface;

pub const RTSLayerEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.RTSLayerEvent";
    base: AllBinaryEventObject = undefined,
    rtsLayer: ?*PathFindingLayerInterface = null,

    fn initFields(this: *Self) void {
        this.rtsLayer = Inheritance.upcast(?*PathFindingLayerInterface, (jclinit_N65674: { Inheritance.clinit(NullPathFindingLayer); break :jclinit_N65674 Inheritance.Declaring(NullPathFindingLayer, "NULL_PATH_FINDING_LAYER").NULL_PATH_FINDING_LAYER; }));
    }
    

    pub fn create1(rtsLayer: ?*PathFindingLayerInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(rtsLayer);
        return this;
    }

    pub fn jinit1(this: *Self, rtsLayer: ?*PathFindingLayerInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ rtsLayer });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn toString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("RTSLayerEvent: \n") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("RTSLayer: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(self.getRtsLayer())) });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    

    pub fn getRtsLayer(self: *Self) ?*PathFindingLayerInterface {
        return Inheritance.upcast(?*PathFindingLayerInterface, self.rtsLayer);
    }
    

    pub fn setRtsLayer(self: *Self, rtsLayer: ?*PathFindingLayerInterface) void {
        self.rtsLayer = rtsLayer;
    }
};

