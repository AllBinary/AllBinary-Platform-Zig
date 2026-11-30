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
const NoDecimalTrigTable = @import("org/allbinary/math/NoDecimalTrigTable.zig").NoDecimalTrigTable;
const BasicWeaponPart = @import("org/allbinary/game/part/weapon/BasicWeaponPart.zig").BasicWeaponPart;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StraightMultiProjectileWeaponPart = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.part.weapon.StraightMultiProjectileWeaponPart";
    base: BasicWeaponPart = undefined,
    weaponLayerCircularStaticPool: ?*WeaponLayerCircularPool = null,
    total: i32 = 0,
    noDecimalTrigTable: ?*NoDecimalTrigTable = null,

    fn initFields(this: *Self) void {
        
        
        this.noDecimalTrigTable = Inheritance.upcast(?*NoDecimalTrigTable, NoDecimalTrigTable.getInstance());
    }
    

    pub fn createStraightMultiProjectileWeaponPart(animationInterface: ?*Animation, weaponLayerCircularStaticPool: ?*WeaponLayerCircularPool) ?*StraightMultiProjectileWeaponPart {
        return Inheritance.callStatic(StraightMultiProjectileWeaponPart, "create7", .{ animationInterface, (jclinit_N65921: { Inheritance.clinit(AllBinaryLayer); break :jclinit_N65921 Inheritance.Declaring(AllBinaryLayer, "NULL_ALLBINARY_LAYER").NULL_ALLBINARY_LAYER; }), weaponLayerCircularStaticPool, 2, (jclinit_N65949: { Inheritance.clinit(WeaponProperties); break :jclinit_N65949 Inheritance.Declaring(WeaponProperties, "NULL_WEAPON_PROPERTIES").NULL_WEAPON_PROPERTIES; }), NoScoreable.getInstance(), (jclinit_N65981: { Inheritance.clinit(RelativeRelationship); break :jclinit_N65981 Inheritance.Declaring(RelativeRelationship, "NULL_RELATIVE_RELATIONSHIP").NULL_RELATIVE_RELATIONSHIP; }) });
    }
    

    pub fn create7(animationInterface: ?*Animation, sourceLayerInterface: ?*AllBinaryLayer, weaponLayerCircularStaticPool: ?*WeaponLayerCircularPool, total: i32, weaponProperties: ?*WeaponProperties, scoreableInterface: ?*ScoreableInterface, relativeRelationship: ?*RelativeRelationship) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit7(animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, total, weaponProperties, scoreableInterface, relativeRelationship);
        return this;
    }

    pub fn jinit7(this: *Self, animationInterface: ?*Animation, sourceLayerInterface: ?*AllBinaryLayer, weaponLayerCircularStaticPool: ?*WeaponLayerCircularPool, total: i32, weaponProperties: ?*WeaponProperties, scoreableInterface: ?*ScoreableInterface, relativeRelationship: ?*RelativeRelationship) void {
        _ = &this;
        Inheritance.construct(&this.base, "create5", .{ animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship });
        this.initFields();
        this.total = total;
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processScore(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager, angle: i16, otherAngle: i16, weaponProperties: ?*WeaponProperties, scoreableInterface: ?*ScoreableInterface) void {
        const sourceLayerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
        const reducedWidth: i32 = (Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.call(sourceLayerInterface.?, "getWidth", .{  }), 8), 10));
        const halfWidth: i32 = (reducedWidth >> @intCast(1));
        const x: i32 = Inheritance.call(Inheritance.fieldPointer(self, "relativeRelationship").*.?, "getX", .{  });
        const y: i32 = Inheritance.call(Inheritance.fieldPointer(self, "relativeRelationship").*.?, "getY", .{  });
        var sine: i64 = 0;
        var beamX: i32 = 0;
        var cosine: i64 = 0;
        var beamY: i32 = 0;
        var weaponLayer: ?*WeaponLayer = null;
        const increment: i32 = @divTrunc(reducedWidth, (self.total - 1));
        var next: i32 = -halfWidth;
        {
            var index: i32 = 0;
            while (index < self.total) : (index += 1) {
            sine = Inheritance.number(i64, (Inheritance.arithmetic(.multiply, next, Inheritance.call(self.noDecimalTrigTable.?, "sin", .{ Inheritance.number(i32, angle) }))));
            beamX = Inheritance.number(i32, (@divTrunc(sine, Inheritance.fieldPointer(self.noDecimalTrigTable.?, "SCALE").*)));
            cosine = Inheritance.number(i64, (Inheritance.arithmetic(.multiply, next, Inheritance.call(self.noDecimalTrigTable.?, "cos", .{ Inheritance.number(i32, angle) }))));
            beamY = -Inheritance.number(i32, (@divTrunc(cosine, Inheritance.fieldPointer(self.noDecimalTrigTable.?, "SCALE").*)));
            weaponLayer = Inheritance.upcast(@TypeOf(weaponLayer), Inheritance.call(self.weaponLayerCircularStaticPool.?, "getInstanceWeaponLayer", .{ sourceLayerInterface, x + beamX, y + beamY, 0, Inheritance.number(i32, angle), Inheritance.number(i32, otherAngle), weaponProperties, scoreableInterface }));
            _ = Inheritance.call(allbinaryLayerManager.?, "append", .{ weaponLayer });
            next += increment;
            }
        }
    }
};

