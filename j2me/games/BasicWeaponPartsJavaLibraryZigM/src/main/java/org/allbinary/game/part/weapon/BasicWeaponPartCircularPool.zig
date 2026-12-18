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
const WeaponProperties = @import("org/allbinary/game/combat/weapon/WeaponProperties.zig").WeaponProperties;
const ScoreableInterface = @import("org/allbinary/game/score/ScoreableInterface.zig").ScoreableInterface;
const RelativeRelationship = @import("org/allbinary/graphics/RelativeRelationship.zig").RelativeRelationship;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const BasicWeaponPart = @import("org/allbinary/game/part/weapon/BasicWeaponPart.zig").BasicWeaponPart;
const BasicWeaponPartFactoryInterface = @import("org/allbinary/game/part/weapon/BasicWeaponPartFactoryInterface.zig").BasicWeaponPartFactoryInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicWeaponPartCircularPool = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.part.weapon.BasicWeaponPartCircularPool";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    basicWeaponPart: ?*BasicWeaponPart = null,
    pub var NULL_BASIC_WEAPON_PART_CIRCULAR_POOL: ?*BasicWeaponPartCircularPool = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = BasicWeaponPartCircularPool.create();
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

    fn initFields(this: *Self) void {
        this.basicWeaponPart = Inheritance.upcast(?*BasicWeaponPart, (jclinit_N65772: { Inheritance.clinit(BasicWeaponPart); break :jclinit_N65772 Inheritance.Declaring(BasicWeaponPart, "NULL_BASIC_WEAPON_PART").NULL_BASIC_WEAPON_PART; }));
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
        this.initFields();
    }
    

    // throws Exception
    pub fn init(self: *Self, basicWeaponPartFactoryInterface: ?*BasicWeaponPartFactoryInterface) void {
        self.basicWeaponPart = Inheritance.upcast(@TypeOf(self.basicWeaponPart), Inheritance.call(basicWeaponPartFactoryInterface.?, "getInstance", .{  }));
    }
    

    // throws Exception
    pub fn getInstance(self: *Self, sourceLayerInterface: ?*AllBinaryLayer, weaponProperties: ?*WeaponProperties, scoreableInterface: ?*ScoreableInterface, relativeRelationship: ?*RelativeRelationship) ?*BasicWeaponPart {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.call(self.basicWeaponPart.?, "init", .{ sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship });
        return Inheritance.upcast(?*BasicWeaponPart, self.basicWeaponPart);
    }
};

