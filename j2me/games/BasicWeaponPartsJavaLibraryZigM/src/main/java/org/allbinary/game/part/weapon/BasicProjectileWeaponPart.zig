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
// package org.allbinary.game.part.weapon

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const WeaponProperties = @import("org/allbinary/game/combat/weapon/WeaponProperties.zig").WeaponProperties;
const WeaponLayer = @import("org/allbinary/game/layer/weapon/WeaponLayer.zig").WeaponLayer;
const WeaponLayerCircularPool = @import("org/allbinary/game/layer/weapon/WeaponLayerCircularPool.zig").WeaponLayerCircularPool;
const NoScoreable = @import("org/allbinary/game/score/NoScoreable.zig").NoScoreable;
const ScoreableInterface = @import("org/allbinary/game/score/ScoreableInterface.zig").ScoreableInterface;
const RelativeRelationship = @import("org/allbinary/graphics/RelativeRelationship.zig").RelativeRelationship;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const BasicWeaponPart = @import("org/allbinary/game/part/weapon/BasicWeaponPart.zig").BasicWeaponPart;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicProjectileWeaponPart = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.part.weapon.BasicProjectileWeaponPart";
    base: BasicWeaponPart = undefined,
    weaponLayerCircularStaticPool: ?*WeaponLayerCircularPool = null,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn createBasicProjectileWeaponPart(animationInterface: ?*Animation, weaponLayerCircularStaticPool: ?*WeaponLayerCircularPool) ?*BasicProjectileWeaponPart {
        return Inheritance.callStatic(BasicProjectileWeaponPart, "create6", .{ animationInterface, (jclinit_N65896: { Inheritance.clinit(AllBinaryLayer); break :jclinit_N65896 Inheritance.Declaring(AllBinaryLayer, "NULL_ALLBINARY_LAYER").NULL_ALLBINARY_LAYER; }), weaponLayerCircularStaticPool, (jclinit_N65920: { Inheritance.clinit(WeaponProperties); break :jclinit_N65920 Inheritance.Declaring(WeaponProperties, "NULL_WEAPON_PROPERTIES").NULL_WEAPON_PROPERTIES; }), NoScoreable.getInstance(), (jclinit_N65952: { Inheritance.clinit(RelativeRelationship); break :jclinit_N65952 Inheritance.Declaring(RelativeRelationship, "NULL_RELATIVE_RELATIONSHIP").NULL_RELATIVE_RELATIONSHIP; }) });
    }
    

    pub fn create6(animationInterface: ?*Animation, sourceLayerInterface: ?*AllBinaryLayer, weaponLayerCircularStaticPool: ?*WeaponLayerCircularPool, weaponProperties: ?*WeaponProperties, scoreableInterface: ?*ScoreableInterface, relativeRelationship: ?*RelativeRelationship) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit6(animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, weaponProperties, scoreableInterface, relativeRelationship);
        return this;
    }

    pub fn jinit6(this: *Self, animationInterface: ?*Animation, sourceLayerInterface: ?*AllBinaryLayer, weaponLayerCircularStaticPool: ?*WeaponLayerCircularPool, weaponProperties: ?*WeaponProperties, scoreableInterface: ?*ScoreableInterface, relativeRelationship: ?*RelativeRelationship) void {
        _ = &this;
        Inheritance.construct(&this.base, "create5", .{ animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship });
        this.initFields();
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processScore(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager, angle: i16, otherAngle: i16, weaponProperties: ?*WeaponProperties, scoreableInterface: ?*ScoreableInterface) void {
        const weaponLayer: ?*WeaponLayer = Inheritance.upcast(?*WeaponLayer, Inheritance.call(self.weaponLayerCircularStaticPool.?, "getInstanceWeaponLayer", .{ Inheritance.call(self, "getOwnerLayerInterface", .{  }), Inheritance.call(Inheritance.fieldPointer(self, "relativeRelationship").*.?, "getX", .{  }), Inheritance.call(Inheritance.fieldPointer(self, "relativeRelationship").*.?, "getY", .{  }), Inheritance.call(Inheritance.fieldPointer(self, "relativeRelationship").*.?, "getZ", .{  }), Inheritance.number(i32, angle), Inheritance.number(i32, otherAngle), weaponProperties, scoreableInterface }));
        _ = Inheritance.call(allbinaryLayerManager.?, "append", .{ weaponLayer });
    }
};

