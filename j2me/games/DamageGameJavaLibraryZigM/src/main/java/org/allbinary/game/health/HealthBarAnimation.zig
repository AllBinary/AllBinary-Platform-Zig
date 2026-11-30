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
// package org.allbinary.game.health

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const BasicHudFactory = @import("org/allbinary/game/graphics/hud/BasicHudFactory.zig").BasicHudFactory;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const HealthBarAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.health.HealthBarAnimation";
    base: Animation = undefined,
    basicColorFactory: ?*BasicColorFactory = null,
    x2: i32 = 0,
    thickness: i32 = 0,
    location: i32 = 0,
    allbinaryLayer: ?*AllBinaryLayer = null,

    fn initFields(this: *Self) void {
        this.basicColorFactory = Inheritance.upcast(?*BasicColorFactory, BasicColorFactory.getInstance());
        this.x2 = 0;
        this.thickness = 0;
        
        
    }
    

    pub fn create2(layerInterface: ?*AllBinaryLayer, location: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(layerInterface, location);
        return this;
    }

    pub fn jinit2(this: *Self, layerInterface: ?*AllBinaryLayer, location: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.allbinaryLayer = layerInterface;
        this.location = location;
        const basicHudFactory: ?*BasicHudFactory = Inheritance.upcast(?*BasicHudFactory, BasicHudFactory.getInstance());
        if (this.location != Inheritance.fieldPointer(basicHudFactory.?, "TOPLEFT").* and this.location != Inheritance.fieldPointer(basicHudFactory.?, "BOTTOMLEFT").*) {
            std.debug.panic("{any}", .{exception: { _ = .{ String.literal("Location Not Valid") }; break :exception error.Exception; }});
        }
        if (Inheritance.arithmetic(.greater, Inheritance.receiver(layerInterface.?, "getWidth").getWidth(), 40)) {
            this.thickness = 3;
        } else if (Inheritance.arithmetic(.greater, Inheritance.receiver(layerInterface.?, "getWidth").getWidth(), 20)) {
            this.thickness = 2;
        } else {
            this.thickness = 1;
        }
        Inheritance.bindOverrides(this);
    }
    

    pub fn onHealthChange(self: *Self, newX2: i32) void {
        self.x2 = newX2;
        const quarter: i32 = (Inheritance.receiver(self.allbinaryLayer.?, "getWidth").getWidth() >> @intCast(2));
        if (self.x2 > quarter * 3) {
            Inheritance.fieldPointer(self, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "basicColor").*), Inheritance.fieldPointer(self.basicColorFactory.?, "GREEN").*);
            Inheritance.fieldPointer(self, "colorP").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "colorP").*), Inheritance.receiverOf(Inheritance.fieldPointer(self, "basicColor").*.?, "intValue").intValue());
        } else if (self.x2 > quarter * 2) {
            Inheritance.fieldPointer(self, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "basicColor").*), Inheritance.fieldPointer(self.basicColorFactory.?, "YELLOW").*);
            Inheritance.fieldPointer(self, "colorP").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "colorP").*), Inheritance.receiverOf(Inheritance.fieldPointer(self, "basicColor").*.?, "intValue").intValue());
        } else if (self.x2 > quarter) {
            Inheritance.fieldPointer(self, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "basicColor").*), Inheritance.fieldPointer(self.basicColorFactory.?, "ORANGE").*);
            Inheritance.fieldPointer(self, "colorP").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "colorP").*), Inheritance.receiverOf(Inheritance.fieldPointer(self, "basicColor").*.?, "intValue").intValue());
        } else {
            Inheritance.fieldPointer(self, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "basicColor").*), Inheritance.fieldPointer(self.basicColorFactory.?, "RED").*);
            Inheritance.fieldPointer(self, "colorP").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "colorP").*), Inheritance.receiverOf(Inheritance.fieldPointer(self, "basicColor").*.?, "intValue").intValue());
        }
    }
    

    pub fn getY(self: *Self) i32 {
        const basicHudFactory: ?*BasicHudFactory = Inheritance.upcast(?*BasicHudFactory, BasicHudFactory.getInstance());
        if (self.location == Inheritance.fieldPointer(basicHudFactory.?, "TOPLEFT").*) {
            return Inheritance.arithmetic(.subtract, Inheritance.receiverOf(Inheritance.receiver(self.allbinaryLayer.?, "getViewPosition").getViewPosition().?, "getY").getY(), 4);
        } else if (self.location == Inheritance.fieldPointer(basicHudFactory.?, "BOTTOMLEFT").*) {
            return Inheritance.receiverOf(Inheritance.receiver(self.allbinaryLayer.?, "getViewPosition").getViewPosition().?, "getY2").getY2() + 4;
        }
        return -1;
    }
};

