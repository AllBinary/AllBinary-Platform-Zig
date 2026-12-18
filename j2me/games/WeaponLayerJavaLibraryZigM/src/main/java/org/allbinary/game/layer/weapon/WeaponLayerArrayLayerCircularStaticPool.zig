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
const CircularIndexUtil = @import("org/allbinary/util/CircularIndexUtil.zig").CircularIndexUtil;
const WeaponLayer = @import("org/allbinary/game/layer/weapon/WeaponLayer.zig").WeaponLayer;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const WeaponLayerArrayLayerCircularStaticPool = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.weapon.WeaponLayerArrayLayerCircularStaticPool";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    MAX: i32 = 0,
    circularIndexUtil: ?*CircularIndexUtil = null,
    WEAPONLAYER_ARRAY: [][]?*WeaponLayer = &.{},
    TWO_WEAPONLAYER_ARRAY: [][]?*WeaponLayer = &.{},
    THREE_WEAPONLAYER_ARRAY: [][]?*WeaponLayer = &.{},
    var instance: ?*WeaponLayerArrayLayerCircularStaticPool = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = WeaponLayerArrayLayerCircularStaticPool.create();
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
        this.MAX = 5;
        this.circularIndexUtil = Inheritance.upcast(?*CircularIndexUtil, Inheritance.callStatic(CircularIndexUtil, "createInstance", .{ this.MAX }));
        this.WEAPONLAYER_ARRAY = array_N65830: { const array_N65830_array = Inheritance.allocateArray([]?*WeaponLayer, @intCast(this.MAX * 2)) catch unreachable; @memset(array_N65830_array, &.{}); break :array_N65830 array_N65830_array; };
        this.TWO_WEAPONLAYER_ARRAY = array_N65912: { const array_N65912_array = Inheritance.allocateArray([]?*WeaponLayer, @intCast(this.MAX)) catch unreachable; @memset(array_N65912_array, &.{}); break :array_N65912 array_N65912_array; };
        this.THREE_WEAPONLAYER_ARRAY = array_N65985: { const array_N65985_array = Inheritance.allocateArray([]?*WeaponLayer, @intCast(this.MAX)) catch unreachable; @memset(array_N65985_array, &.{}); break :array_N65985 array_N65985_array; };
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
    

    pub fn getInstance() ?*WeaponLayerArrayLayerCircularStaticPool {
        Self.jclinit();
        return Inheritance.upcast(?*WeaponLayerArrayLayerCircularStaticPool, Inheritance.upcast(?*WeaponLayerArrayLayerCircularStaticPool, WeaponLayerArrayLayerCircularStaticPool.instance));
    }
    

    pub fn init(self: *Self) void {
        {
            var index: i32 = 0;
            while (index < self.MAX) : (index += 1) {
            self.WEAPONLAYER_ARRAY[@intCast(index)] = Inheritance.upcast(@TypeOf(self.WEAPONLAYER_ARRAY[@intCast(index)]), array_N66089: { const array_N66089_array = Inheritance.allocateArray(?*WeaponLayer, @intCast(1)) catch unreachable; @memset(array_N66089_array, null); break :array_N66089 array_N66089_array; });
            self.TWO_WEAPONLAYER_ARRAY[@intCast(index)] = Inheritance.upcast(@TypeOf(self.TWO_WEAPONLAYER_ARRAY[@intCast(index)]), array_N66144: { const array_N66144_array = Inheritance.allocateArray(?*WeaponLayer, @intCast(2)) catch unreachable; @memset(array_N66144_array, null); break :array_N66144 array_N66144_array; });
            self.THREE_WEAPONLAYER_ARRAY[@intCast(index)] = Inheritance.upcast(@TypeOf(self.THREE_WEAPONLAYER_ARRAY[@intCast(index)]), array_N66199: { const array_N66199_array = Inheritance.allocateArray(?*WeaponLayer, @intCast(3)) catch unreachable; @memset(array_N66199_array, null); break :array_N66199 array_N66199_array; });
            }
        }
        self.WEAPONLAYER_ARRAY = self.WEAPONLAYER_ARRAY;
        self.TWO_WEAPONLAYER_ARRAY = self.TWO_WEAPONLAYER_ARRAY;
        self.THREE_WEAPONLAYER_ARRAY = self.THREE_WEAPONLAYER_ARRAY;
    }
    

    pub fn getWeaponLayerArrays(self: *Self, size: i32) [][]?*WeaponLayer {
        if (size == 1) {
            return self.WEAPONLAYER_ARRAY;
        } else if (size == 2) {
            return self.TWO_WEAPONLAYER_ARRAY;
        } else if (size == 3) {
            return self.THREE_WEAPONLAYER_ARRAY;
        }
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    // throws Exception
    pub fn getInstanceArray(self: *Self, size: i32) []?*WeaponLayer {
        const weaponLayerArray: []?*WeaponLayer = Inheritance.call(self, "getWeaponLayerArrays", .{ size })[@intCast(Inheritance.call(self.circularIndexUtil.?, "getIndex", .{  }))];
        _ = Inheritance.call(self.circularIndexUtil.?, "next", .{  });
        return weaponLayerArray;
    }
};

