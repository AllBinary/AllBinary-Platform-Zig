// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.view

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const Layer = @import("org/allbinary/layer/Layer.zig").Layer;
const NullLayer = @import("org/allbinary/layer/NullLayer.zig").NullLayer;
const ViewPosition = @import("org/allbinary/view/ViewPosition.zig").ViewPosition;

pub const StaticTileLayerIntoPositionViewPosition = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition";
    base: ViewPosition = undefined,
    var tiledLayer: ?*Layer = null;
    pub var layer: ?*AllBinaryLayer = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        tiledLayer = Inheritance.upcast(?*Layer, NullLayer.getInstance());
        layer = Inheritance.upcast(?*AllBinaryLayer, (jclinit_N65801: { Inheritance.clinit(AllBinaryLayer); break :jclinit_N65801 Inheritance.Declaring(AllBinaryLayer, "NULL_ALLBINARY_LAYER").NULL_ALLBINARY_LAYER; }));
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
        Inheritance.clinit(ViewPosition);
        staticInit();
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
        Inheritance.construct(&this.base, "create3", .{ 0, 0, 0 });
        Inheritance.bindOverrides(this);
    }
    

    pub fn getX(self: *Self) i32 {
        return Inheritance.arithmetic(.subtract, Inheritance.callSuper(&self.base, "getX", .{  }), Inheritance.call(StaticTileLayerIntoPositionViewPosition.tiledLayer.?, "getXP", .{  }));
    }
    

    pub fn getY(self: *Self) i32 {
        return Inheritance.arithmetic(.subtract, Inheritance.callSuper(&self.base, "getY", .{  }), Inheritance.call(StaticTileLayerIntoPositionViewPosition.tiledLayer.?, "getYP", .{  }));
    }
    

    pub fn getZ(self: *Self) i32 {
        return Inheritance.arithmetic(.subtract, Inheritance.callSuper(&self.base, "getZ", .{  }), Inheritance.call(StaticTileLayerIntoPositionViewPosition.tiledLayer.?, "getZP", .{  }));
    }
    

    pub fn setTiledLayer(tiledLayer_: ?*AllBinaryTiledLayer) void {
        Self.jclinit();
        StaticTileLayerIntoPositionViewPosition.tiledLayer = Inheritance.upcast(@TypeOf(StaticTileLayerIntoPositionViewPosition.tiledLayer), tiledLayer_);
    }
};

