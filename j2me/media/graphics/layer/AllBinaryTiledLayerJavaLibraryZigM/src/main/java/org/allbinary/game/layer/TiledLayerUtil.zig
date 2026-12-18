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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;

pub const TiledLayerUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.TiledLayerUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*TiledLayerUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TiledLayerUtil.create();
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
    

    pub fn getInstance() ?*TiledLayerUtil {
        Self.jclinit();
        return Inheritance.upcast(?*TiledLayerUtil, Inheritance.upcast(?*TiledLayerUtil, TiledLayerUtil.instance));
    }
    

    pub fn keepOnBorderdMapX(self: *Self, terrainTiledLayer: ?*AllBinaryTiledLayer, x: i32, width: i32, mapBorderBufferWidth: i32) i32 {
        _ = &self;
        var newX: i32 = x;
        const maxRight: i32 = Inheritance.arithmetic(.subtract, Inheritance.arithmetic(.subtract, Inheritance.call(terrainTiledLayer.?, "getWidth", .{  }), width), mapBorderBufferWidth);
        if (x + width > maxRight) {
            newX = maxRight;
        }
        if (x < mapBorderBufferWidth) {
            newX = mapBorderBufferWidth;
        }
        return newX;
    }
    

    pub fn keepOnBorderdMapY(self: *Self, terrainTiledLayer: ?*AllBinaryTiledLayer, y: i32, height: i32, mapBorderBufferHeight: i32) i32 {
        _ = &self;
        var newY: i32 = y;
        const maxBottom: i32 = Inheritance.arithmetic(.subtract, Inheritance.arithmetic(.subtract, Inheritance.call(terrainTiledLayer.?, "getHeight", .{  }), height), mapBorderBufferHeight);
        if (y + height > maxBottom) {
            newY = maxBottom;
        }
        if (y < mapBorderBufferHeight) {
            newY = mapBorderBufferHeight;
        }
        return newY;
    }
    

    pub fn keepOnMapX(self: *Self, terrainTiledLayer: ?*AllBinaryTiledLayer, x: i32, width: i32) i32 {
        _ = &self;
        var newX: i32 = x;
        const maxRight: i32 = Inheritance.arithmetic(.subtract, Inheritance.call(terrainTiledLayer.?, "getWidth", .{  }), width);
        if (x >= maxRight) {
            newX = maxRight;
        }
        if (x < 0) {
            newX = 0;
        }
        return newX;
    }
    

    pub fn keepOnMapY(self: *Self, terrainTiledLayer: ?*AllBinaryTiledLayer, y: i32, height: i32) i32 {
        _ = &self;
        var newY: i32 = y;
        const maxBottom: i32 = Inheritance.arithmetic(.subtract, Inheritance.call(terrainTiledLayer.?, "getHeight", .{  }), height);
        if (y >= maxBottom) {
            newY = maxBottom;
        }
        if (y < 0) {
            newY = 0;
        }
        return newY;
    }
};

