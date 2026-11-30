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
// package org.allbinary.layer.relationship

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const RelativeLayerRelationship = @import("org/allbinary/layer/relationship/RelativeLayerRelationship.zig").RelativeLayerRelationship;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const MiddleRelativeLayerRelationship = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.layer.relationship.MiddleRelativeLayerRelationship";
    base: RelativeLayerRelationship = undefined,
    

    pub fn create1(layer: ?*AllBinaryLayer) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(layer);
        return this;
    }

    pub fn jinit1(this: *Self, layer: ?*AllBinaryLayer) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ layer, Inheritance.call(PointFactory.getInstance().?, "createXY", .{ Inheritance.receiver(layer.?, "getHalfWidth").getHalfWidth(), Inheritance.receiver(layer.?, "getHalfHeight").getHalfHeight() }), Inheritance.receiverOf(BasicArrayListUtil.getInstance().?, "getImmutableInstance").getImmutableInstance() });
        Inheritance.bindOverrides(this);
    }
};

