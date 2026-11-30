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
// package org.allbinary.game.ag.ai.scroller

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const BasicAI = @import("org/allbinary/game/ai/BasicAI.zig").BasicAI;
const BasicGroupFactory = @import("org/allbinary/game/identification/BasicGroupFactory.zig").BasicGroupFactory;
const GameInput = @import("org/allbinary/game/input/GameInput.zig").GameInput;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const WeaponLayer = @import("org/allbinary/game/layer/weapon/WeaponLayer.zig").WeaponLayer;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const MathUtil = @import("org/allbinary/logic/math/MathUtil.zig").MathUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasePatrolAI = @import("org/allbinary/game/ag/ai/scroller/BasePatrolAI.zig").BasePatrolAI;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const FlockingAI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.scroller.FlockingAI";
    base: BasicAI = undefined,
    allowedDistance: i32 = 0,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create3(hashtable: ?*ABHashtable, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(hashtable, ownerLayerInterface, gameInput);
        return this;
    }

    pub fn jinit3(this: *Self, hashtable: ?*ABHashtable, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ ownerLayerInterface, gameInput });
        this.initFields();
        const allowedDistance: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.cast(?*Integer, Inheritance.call(hashtable.?, "get", .{ (jclinit_N66019: { Inheritance.clinit(BasePatrolAI); break :jclinit_N66019 Inheritance.Declaring(BasePatrolAI, "MAX_DISTANCE").MAX_DISTANCE; }) })));
        this.allowedDistance = allowedDistance.?.intValue();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processAI(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = allBinaryLayerManager;
        var maxDistance: i32 = 0;
        var farAllbinaryLayer: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, (jclinit_N66263: { Inheritance.clinit(AllBinaryLayer); break :jclinit_N66263 Inheritance.Declaring(AllBinaryLayer, "NULL_ALLBINARY_LAYER").NULL_ALLBINARY_LAYER; }));
        const groupLayerManagerListener: ?*GroupLayerManagerListener = Inheritance.upcast(?*GroupLayerManagerListener, GroupLayerManagerListener.getInstance());
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(groupLayerManagerListener.?, "getList", .{ Inheritance.fieldPointer(BasicGroupFactory.getInstance().?, "ENEMY").* }));
        const size: i32 = list.?.size();
        var allBinaryLayer: ?*AllBinaryLayer = null;
        var ownerLayerInterface: ?*AllBinaryLayer = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            allBinaryLayer = Inheritance.upcast(@TypeOf(allBinaryLayer), Inheritance.cast(?*AllBinaryLayer, Inheritance.call(list.?, "get", .{ index })));
            if (!Object.same(Inheritance.receiver(allBinaryLayer.?, "getType").getType(), WeaponLayer.getStaticType())) {
                const distance: i32 = Inheritance.call(self, "getXYDistance", .{ allBinaryLayer });
                if (distance > maxDistance) {
                    maxDistance = distance;
                    farAllbinaryLayer = allBinaryLayer;
                    if (distance > self.allowedDistance) {
                        break;
                    }
                }
            }
            }
        }
        if (maxDistance > self.allowedDistance) {
            if (!Object.same(farAllbinaryLayer, (jclinit_N66912: { Inheritance.clinit(AllBinaryLayer); break :jclinit_N66912 Inheritance.Declaring(AllBinaryLayer, "NULL_ALLBINARY_LAYER").NULL_ALLBINARY_LAYER; }))) {
                ownerLayerInterface = Inheritance.upcast(@TypeOf(ownerLayerInterface), Inheritance.receiver(self, "getOwnerLayerInterface").getOwnerLayerInterface());
                if (Inheritance.arithmetic(.less, Inheritance.receiver(farAllbinaryLayer.?, "getXP").getXP(), Inheritance.receiver(ownerLayerInterface.?, "getXP").getXP())) {
                    _ = Inheritance.call(self, "processKeyAI", .{ (jclinit_N67268: { Inheritance.clinit(Canvas); break :jclinit_N67268 Inheritance.Declaring(Canvas, "LEFT").LEFT; }) });
                } else if (Inheritance.arithmetic(.greater, Inheritance.receiver(farAllbinaryLayer.?, "getXP").getXP(), Inheritance.receiver(ownerLayerInterface.?, "getXP").getXP())) {
                    _ = Inheritance.call(self, "processKeyAI", .{ (jclinit_N67226: { Inheritance.clinit(Canvas); break :jclinit_N67226 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; }) });
                } else if (Inheritance.arithmetic(.greater, Inheritance.receiver(farAllbinaryLayer.?, "getYP").getYP(), Inheritance.receiver(ownerLayerInterface.?, "getYP").getYP())) {
                    _ = Inheritance.call(self, "processKeyAI", .{ (jclinit_N67184: { Inheritance.clinit(Canvas); break :jclinit_N67184 Inheritance.Declaring(Canvas, "UP").UP; }) });
                } else if (Inheritance.arithmetic(.less, Inheritance.receiver(farAllbinaryLayer.?, "getYP").getYP(), Inheritance.receiver(ownerLayerInterface.?, "getYP").getYP())) {
                    _ = Inheritance.call(self, "processKeyAI", .{ (jclinit_N67142: { Inheritance.clinit(Canvas); break :jclinit_N67142 Inheritance.Declaring(Canvas, "DOWN").DOWN; }) });
                }
            }
        }
    }
    

    pub fn getXYDistance(self: *Self, allBinaryLayer: ?*AllBinaryLayer) i32 {
        const ownerLayerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.receiver(self, "getOwnerLayerInterface").getOwnerLayerInterface());
        const xTotalDistance: i32 = Inheritance.arithmetic(.subtract, (Inheritance.plus(Inheritance.receiver(allBinaryLayer.?, "getXP").getXP(), Inheritance.receiver(allBinaryLayer.?, "getHalfWidth").getHalfWidth())), (Inheritance.plus(Inheritance.receiver(ownerLayerInterface.?, "getXP").getXP(), Inheritance.receiver(ownerLayerInterface.?, "getHalfWidth").getHalfWidth())));
        const yTotalDistance: i32 = Inheritance.arithmetic(.subtract, (Inheritance.plus(Inheritance.receiver(allBinaryLayer.?, "getYP").getYP(), Inheritance.receiver(allBinaryLayer.?, "getHalfHeight").getHalfHeight())), (Inheritance.plus(Inheritance.receiver(ownerLayerInterface.?, "getYP").getYP(), Inheritance.receiver(ownerLayerInterface.?, "getHalfHeight").getHalfHeight())));
        const mathUtil: ?*MathUtil = Inheritance.upcast(?*MathUtil, MathUtil.getInstance());
        const totalDistance: i32 = Inheritance.plus(Inheritance.call(mathUtil.?, "abs", .{ xTotalDistance }), Inheritance.call(mathUtil.?, "abs", .{ yTotalDistance }));
        return totalDistance;
    }
};

