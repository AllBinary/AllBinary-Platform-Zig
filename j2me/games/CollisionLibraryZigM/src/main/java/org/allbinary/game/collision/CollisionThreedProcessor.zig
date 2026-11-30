// Generated Code Do Not Modify
// package org.allbinary.game.collision

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const CollisionProcessor = @import("org/allbinary/game/collision/CollisionProcessor.zig").CollisionProcessor;

pub const CollisionThreedProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.collision.CollisionThreedProcessor";
    base: CollisionProcessor = undefined,

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn isCollision(self: *Self, myLayer: ?*AllBinaryLayer, myLayer2: ?*AllBinaryLayer) bool {
        _ = &self;
        if (Inheritance.arithmetic(.greater_equal, Inheritance.receiver(myLayer2.?, "getXP").getXP(), Inheritance.receiver(myLayer.?, "getX2").getX2()) or Inheritance.arithmetic(.greater_equal, Inheritance.receiver(myLayer2.?, "getYP").getYP(), Inheritance.receiver(myLayer.?, "getY2").getY2()) or Inheritance.arithmetic(.less_equal, Inheritance.receiver(myLayer2.?, "getX2").getX2(), Inheritance.receiver(myLayer.?, "getXP").getXP()) or Inheritance.arithmetic(.less_equal, Inheritance.receiver(myLayer2.?, "getY2").getY2(), Inheritance.receiver(myLayer.?, "getYP").getYP()) or Inheritance.arithmetic(.less, Inheritance.receiver(myLayer2.?, "getZP").getZP(), Inheritance.receiver(myLayer.?, "getZ2").getZ2()) or Inheritance.arithmetic(.greater, Inheritance.receiver(myLayer2.?, "getZ2").getZ2(), Inheritance.receiver(myLayer.?, "getZP").getZP())) {
            return false;
        } else {
            return true;
        }
    }
};

