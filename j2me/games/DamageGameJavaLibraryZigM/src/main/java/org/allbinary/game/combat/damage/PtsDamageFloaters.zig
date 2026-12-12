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
// package org.allbinary.game.combat.damage

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorArrayIndexer = @import("org/allbinary/graphics/color/BasicColorArrayIndexer.zig").BasicColorArrayIndexer;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const BasicColorSetUtil = @import("org/allbinary/graphics/color/BasicColorSetUtil.zig").BasicColorSetUtil;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const CharArrayFactory = @import("org/allbinary/logic/java/character/CharArrayFactory.zig").CharArrayFactory;
const PrimitiveLongUtil = @import("org/allbinary/logic/math/PrimitiveLongUtil.zig").PrimitiveLongUtil;
const CircularIndexUtil = @import("org/allbinary/util/CircularIndexUtil.zig").CircularIndexUtil;
const ViewPosition = @import("org/allbinary/view/ViewPosition.zig").ViewPosition;
const ViewPositionBase = @import("org/allbinary/view/ViewPositionBase.zig").ViewPositionBase;
const DamageFloaters = @import("org/allbinary/game/combat/damage/DamageFloaters.zig").DamageFloaters;

pub const PtsDamageFloaters = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.combat.damage.PtsDamageFloaters";
    base: DamageFloaters = undefined,
    basicSetColorUtil: ?*BasicColorSetUtil = null,
    layerInterface: ?*AllBinaryLayer = null,
    lastDamage: []i32 = &.{},
    lastDamageString: [][]u16 = &.{},
    lastDamageStringSizeArray: []i32 = &.{},
    circularIndexUtil: ?*CircularIndexUtil = null,
    primitiveLongUtil: ?*PrimitiveLongUtil = null,
    myRandomFactory: ?*MyRandomFactory = null,
    var basicColorArrayIndexer: ?*BasicColorArrayIndexer = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        basicColorArrayIndexer = Inheritance.callStatic(BasicColorArrayIndexer, "create1", .{ (allocator.dupe(?*BasicColor, &[_]?*BasicColor{ Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "WHITE").*), Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "RED").*), Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "YELLOW").*), Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "BLUE").*) }) catch unreachable) });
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
        Inheritance.clinit(DamageFloaters);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.basicSetColorUtil = Inheritance.upcast(?*BasicColorSetUtil, BasicColorSetUtil.getInstance());
        
        this.lastDamage = array_N66034: { const array_N66034_array = Inheritance.allocateArray(i32, @intCast(5)) catch unreachable; @memset(array_N66034_array, 0); break :array_N66034 array_N66034_array; };
        this.lastDamageString = array_N66088: { const array_N66088_array = Inheritance.allocateArray([]u16, @intCast(5)) catch unreachable; for (array_N66088_array) |*array_N66088_row| { array_N66088_row.* = Inheritance.allocateArray(u16, @intCast(0)) catch unreachable; @memset(array_N66088_row.*, 0); } break :array_N66088 array_N66088_array; };
        this.lastDamageStringSizeArray = array_N66151: { const array_N66151_array = Inheritance.allocateArray(i32, @intCast(5)) catch unreachable; @memset(array_N66151_array, 0); break :array_N66151 array_N66151_array; };
        this.circularIndexUtil = Inheritance.upcast(?*CircularIndexUtil, Inheritance.callStatic(CircularIndexUtil, "createInstance", .{ 5 }));
        
        this.myRandomFactory = Inheritance.upcast(?*MyRandomFactory, MyRandomFactory.getInstance());
    }
    

    pub fn create1(layerInterface: ?*AllBinaryLayer) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(layerInterface);
        return this;
    }

    pub fn jinit1(this: *Self, layerInterface: ?*AllBinaryLayer) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.primitiveLongUtil = Inheritance.upcast(@TypeOf(this.primitiveLongUtil), Inheritance.callStatic(PrimitiveLongUtil, "createPowerOfTen", .{ 100000 }));
        this.layerInterface = layerInterface;
        const CHAR_ARRAY: []u16 = Inheritance.call(CharArrayFactory.getInstance().?, "getZeroCharArray", .{  });
        {
            var index: i32 = @as(i32, @intCast(this.lastDamageString.len)) - 1;
            while (index >= 0) : (index -= 1) {
            this.lastDamageString[@intCast(index)] = Inheritance.upcast(@TypeOf(this.lastDamageString[@intCast(index)]), CHAR_ARRAY);
            }
        }
        Inheritance.bindOverrides(this);
    }
    

    pub fn add(self: *Self, damage: i32) void {
        const index: i32 = Inheritance.call(self.circularIndexUtil.?, "getIndex", .{  });
        self.lastDamage[@intCast(index)] = damage;
        self.lastDamageString[@intCast(index)] = Inheritance.upcast(@TypeOf(self.lastDamageString[@intCast(index)]), Inheritance.call(self.primitiveLongUtil.?, "getCharArray", .{ self.lastDamage[@intCast(index)] }));
        self.lastDamageStringSizeArray[@intCast(index)] = Inheritance.call(self.primitiveLongUtil.?, "getCurrentTotalDigits", .{  });
        _ = Inheritance.call(self.circularIndexUtil.?, "next", .{  });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(self.layerInterface.?, "getViewPosition", .{  }));
        const x: i32 = Inheritance.call(viewPosition.?, "getX", .{  });
        const y: i32 = Inheritance.call(viewPosition.?, "getY", .{  });
        {
            var index: i32 = @as(i32, @intCast(self.lastDamage.len)) - 1;
            while (index >= 0) : (index -= 1) {
            if (self.lastDamage[@intCast(index)] != 0) {
                const delta: i32 = 10 * (index + 2);
                _ = Inheritance.call(self.basicSetColorUtil.?, "setBasicColorP", .{ graphics, Inheritance.call(PtsDamageFloaters.basicColorArrayIndexer.?, "get", .{  }) });
                _ = Inheritance.call(graphics.?, "drawChars", .{ self.lastDamageString[@intCast(index)], 0, self.lastDamageStringSizeArray[@intCast(index)], Inheritance.arithmetic(.subtract, x, Inheritance.call(self.myRandomFactory.?, "getNextInt", .{ delta })), y - delta, 0 });
                _ = Inheritance.call(PtsDamageFloaters.basicColorArrayIndexer.?, "next", .{  });
            }
            self.lastDamage[@intCast(index)] = 0;
            }
        }
    }
};

