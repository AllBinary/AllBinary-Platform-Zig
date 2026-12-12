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
// package org.allbinary.game.layer.weapon

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CollidableHelperFactory = @import("org/allbinary/game/collision/CollidableHelperFactory.zig").CollidableHelperFactory;
const CollidableInterfaceCompositeInterface = @import("org/allbinary/game/collision/CollidableInterfaceCompositeInterface.zig").CollidableInterfaceCompositeInterface;
const CollisionHelper = @import("org/allbinary/game/collision/CollisionHelper.zig").CollisionHelper;
const CollisionType = @import("org/allbinary/game/collision/CollisionType.zig").CollisionType;
const CollisionTypeFactory = @import("org/allbinary/game/collision/CollisionTypeFactory.zig").CollisionTypeFactory;
const DamageableInterface = @import("org/allbinary/game/combat/damage/DamageableInterface.zig").DamageableInterface;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const CollidableDestroyableDamageableBehavior = @import("org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior.zig").CollidableDestroyableDamageableBehavior;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CollidableWeaponBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.weapon.CollidableWeaponBehavior";
    base: CollidableDestroyableDamageableBehavior = undefined,
    collided: bool = false,
    collisionHelper: ?*CollisionHelper = null,
    var NULL_COLLIDABLE_WEAPON_BEHAVIOR: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_COLLIDABLE_WEAPON_BEHAVIOR = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        Inheritance.clinit(CollidableDestroyableDamageableBehavior);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.collided = false;
        
    }
    

    pub fn getNullInstance() ?*CollidableWeaponBehavior {
        Self.jclinit();
        if (Object.same(CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR = Inheritance.upcast(@TypeOf(CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR), Inheritance.callStatic(CollidableWeaponBehavior, "create1", .{ false }));
        }
        return Inheritance.upcast(?*CollidableWeaponBehavior, Inheritance.upcast(?*CollidableWeaponBehavior, Inheritance.cast(?*CollidableWeaponBehavior, CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR)));
    }
    

    pub fn create1(collidable: bool) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(collidable);
        return this;
    }

    pub fn jinit1(this: *Self, collidable: bool) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ collidable });
        this.initFields();
        _ = Inheritance.call(this, "setCollided", .{ false });
        _ = Inheritance.call(this, "setCollidable", .{ true });
        this.collisionHelper = Inheritance.upcast(@TypeOf(this.collisionHelper), CollidableHelperFactory.getInstance());
        Inheritance.bindOverrides(this);
    }
    

    pub fn init(self: *Self, sourceLayerInterface: ?*AllBinaryLayer) void {
        _ = Inheritance.call(self, "setCollided", .{ false });
        _ = Inheritance.call(self.collisionHelper.?, "setOwnerLayerInterface", .{ sourceLayerInterface });
    }
    

    pub fn isCollision(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collisionLayer: ?*CollidableCompositeLayer) bool {
        if (Inheritance.call(self.collisionHelper.?, "isCollidable", .{ collisionLayer })) {
            if (!Object.same(Inheritance.call(ownerLayer.?, "getGroupInterface", .{  })[@intCast(0)], Inheritance.call(collisionLayer.?, "getGroupInterface", .{  })[@intCast(0)])) {
                return Inheritance.callSuper(&self.base, "isCollision", .{ ownerLayer, collisionLayer });
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn collide(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collisionLayer: ?*CollidableCompositeLayer) void {
        _ = Inheritance.callSuper(&self.base, "collide", .{ ownerLayer, collisionLayer });
        self.collided = true;
    }
    

    pub fn isCollisionInterface(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collidableInterfaceCompositeInterface: ?*CollidableInterfaceCompositeInterface) bool {
        if (Inheritance.call(self.collisionHelper.?, "isCollidable", .{ Inheritance.cast(?*CollidableCompositeLayer, collidableInterfaceCompositeInterface) })) {
            const layerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.cast(?*AllBinaryLayer, collidableInterfaceCompositeInterface));
            if (!Object.same(Inheritance.call(ownerLayer.?, "getGroupInterface", .{  })[@intCast(0)], Inheritance.call(layerInterface.?, "getGroupInterface", .{  })[@intCast(0)])) {
                if (Inheritance.call(Inheritance.fieldPointer(self, "layerCollisionUtil").*.?, "isCollision", .{ ownerLayer, layerInterface })) {
                    return true;
                }
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn collideInterface(self: *Self, ownerLayer: ?*CollidableCompositeLayer, collidableInterfaceCompositeInterface: ?*CollidableInterfaceCompositeInterface) void {
        const ownerDamageableInterface: ?*DamageableInterface = Inheritance.upcast(?*DamageableInterface, Inheritance.cast(?*DamageableInterface, ownerLayer));
        const damageableInterface: ?*DamageableInterface = Inheritance.upcast(?*DamageableInterface, Inheritance.cast(?*DamageableInterface, collidableInterfaceCompositeInterface));
        _ = Inheritance.call(Inheritance.fieldPointer(self, "damageUtil").*.?, "process", .{ ownerDamageableInterface, damageableInterface });
        self.collided = true;
    }
    

    pub fn getCollisionTypeWith(self: *Self, layerInterface: ?*AllBinaryLayer) ?*CollisionType {
        _ = layerInterface;
        _ = &self;
        return Inheritance.upcast(?*CollisionType, Inheritance.upcast(?*CollisionType, Inheritance.fieldPointer(CollisionTypeFactory.getInstance().?, "COLLISION").*));
    }
    

    pub fn isCollided(self: *Self) bool {
        return self.collided;
    }
    

    pub fn setCollided(self: *Self, collided: bool) void {
        self.collided = collided;
    }
};

