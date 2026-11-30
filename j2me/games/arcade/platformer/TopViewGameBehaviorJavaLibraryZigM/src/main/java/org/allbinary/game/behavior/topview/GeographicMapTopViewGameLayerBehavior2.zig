// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const MultiGeographicMapBehavior = @import("org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.zig").MultiGeographicMapBehavior;
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const GravityUtil = @import("org/allbinary/game/physics/acceleration/GravityUtil.zig").GravityUtil;
const VelocityProperties = @import("org/allbinary/game/physics/velocity/VelocityProperties.zig").VelocityProperties;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCellType = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellType.zig").GeographicMapCellType;
const SimpleGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.zig").SimpleGeographicMapCellPositionFactory;
const GeographicMapTopViewLayerBehavior = @import("org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.zig").GeographicMapTopViewLayerBehavior;
const TopViewCharacterInterface = @import("org/allbinary/game/behavior/topview/TopViewCharacterInterface.zig").TopViewCharacterInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GeographicMapTopViewGameLayerBehavior2 = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior2";
    base: GeographicMapTopViewLayerBehavior = undefined,
    gravityUtil: ?*GravityUtil = null,
    geographicMapBehavior: ?*MultiGeographicMapBehavior = null,
    autoStepBlocks: bool = false,
    offsetY: i32 = 0,
    previousGeographicMapCellPosition: ?*GeographicMapCellPosition = null,

    fn initFields(this: *Self) void {
        this.gravityUtil = Inheritance.upcast(?*GravityUtil, GravityUtil.getInstance());
        this.geographicMapBehavior = MultiGeographicMapBehavior.create();
        
        
        this.previousGeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N66107: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66107 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
    }
    

    pub fn create3(maxGravityActionIndex: i32, autoStepBlocks: bool, offsetY: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(maxGravityActionIndex, autoStepBlocks, offsetY);
        return this;
    }

    pub fn jinit3(this: *Self, maxGravityActionIndex: i32, autoStepBlocks: bool, offsetY: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ maxGravityActionIndex });
        this.initFields();
        this.autoStepBlocks = autoStepBlocks;
        this.offsetY = offsetY;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn gravity(self: *Self, velocityProperties: ?*VelocityProperties, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, geographicMapCellPosition: ?*GeographicMapCellPosition) void {
        if (!Object.same(geographicMapCellPosition, (jclinit_N66322: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66322 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            _ = Inheritance.call(self.geographicMapBehavior.?, "getCellTypeAt", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition });
            const hasSolidBlock: bool = Inheritance.call(self, "hasSolidBlock", .{ geographicMapInterfaceArray, geographicMapCellTypeArray });
            if (!hasSolidBlock) {
                _ = Inheritance.call(self.gravityUtil.?, "process", .{ velocityProperties, Inheritance.fieldPointer(self.gravityUtil.?, "GAME_GRAVITY_VELOCITY").* });
                _ = Inheritance.receiver(velocityProperties.?, "limitXYToForwardAndReverseMaxVelocity").limitXYToForwardAndReverseMaxVelocity();
                _ = Inheritance.call(self, "gravity", .{  });
            } else {
            }
        }
    }
    

    // throws Exception
    pub fn getPositionTopLeft(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, layer: ?*AllBinaryLayer, x: i32, y: i32) ?*GeographicMapCellPosition {
        _ = &self;
        const xCellPosition: i32 = Inheritance.receiver(layer.?, "getXP").getXP() + -x;
        const yCellPosition: i32 = Inheritance.receiver(layer.?, "getYP").getYP() + -y;
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getCellPositionAtXYNoThrow", .{ xCellPosition, yCellPosition }));
    }
    

    // throws Exception
    pub fn getPositionTopRight(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, layer: ?*AllBinaryLayer, x: i32, y: i32) ?*GeographicMapCellPosition {
        _ = &self;
        const xCellPosition: i32 = Inheritance.plus(Inheritance.receiver(layer.?, "getXP").getXP() + -x, Inheritance.receiver(layer.?, "getWidth").getWidth());
        const yCellPosition: i32 = Inheritance.receiver(layer.?, "getYP").getYP() + -y;
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getCellPositionAtXYNoThrow", .{ xCellPosition, yCellPosition }));
    }
    

    // throws Exception
    pub fn getPositionBottomLeft(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, layer: ?*AllBinaryLayer, x: i32, y: i32) ?*GeographicMapCellPosition {
        _ = &self;
        const xCellPosition: i32 = Inheritance.receiver(layer.?, "getXP").getXP() + -x;
        const yCellPosition: i32 = Inheritance.plus(Inheritance.receiver(layer.?, "getYP").getYP() + -y, Inheritance.receiver(layer.?, "getHeight").getHeight());
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getCellPositionAtXYNoThrow", .{ xCellPosition, yCellPosition }));
    }
    

    // throws Exception
    pub fn getPositionBottomRight(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, layer: ?*AllBinaryLayer, x: i32, y: i32) ?*GeographicMapCellPosition {
        _ = &self;
        const xCellPosition: i32 = Inheritance.plus(Inheritance.receiver(layer.?, "getXP").getXP() + -x, Inheritance.receiver(layer.?, "getWidth").getWidth());
        const yCellPosition: i32 = Inheritance.plus(Inheritance.receiver(layer.?, "getYP").getYP() + -y, Inheritance.receiver(layer.?, "getHeight").getHeight());
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getCellPositionAtXYNoThrow", .{ xCellPosition, yCellPosition }));
    }
    

    // throws Exception
    pub fn getLeftPosition(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, layer: ?*AllBinaryLayer) ?*GeographicMapCellPosition {
        _ = &self;
        const xCellPosition: i32 = Inheritance.receiver(layer.?, "getXP").getXP();
        const yCellPosition: i32 = Inheritance.plus(Inheritance.receiver(layer.?, "getYP").getYP(), Inheritance.receiver(layer.?, "getHeight").getHeight());
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getCellPositionAtXYNoThrow", .{ xCellPosition, yCellPosition }));
    }
    

    // throws Exception
    pub fn getRightPosition(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, layer: ?*AllBinaryLayer) ?*GeographicMapCellPosition {
        _ = &self;
        const xCellPosition: i32 = Inheritance.plus(Inheritance.receiver(layer.?, "getXP").getXP(), Inheritance.receiver(layer.?, "getWidth").getWidth());
        const yCellPosition: i32 = Inheritance.plus(Inheritance.receiver(layer.?, "getYP").getYP(), Inheritance.receiver(layer.?, "getHeight").getHeight());
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterfaceArray[@intCast(0)].?, "getCellPositionAtXYNoThrow", .{ xCellPosition, yCellPosition }));
    }
    

    // throws Exception
    pub fn getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer, x: i32, y: i32) ?*GeographicMapCellPosition {
        var geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N68626: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N68626 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
        const topLeftGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getPositionTopLeft", .{ geographicMapInterfaceArray, layer, x, y }));
        geographicMapCellPosition = Inheritance.upcast(@TypeOf(geographicMapCellPosition), Inheritance.call(self, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, topLeftGeographicMapCellPosition, velocityProperties, layer }));
        if (Object.same(geographicMapCellPosition, (jclinit_N68824: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N68824 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N68849: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N68849 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        }
        const topRightGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getPositionTopRight", .{ geographicMapInterfaceArray, layer, x, y }));
        geographicMapCellPosition = Inheritance.upcast(@TypeOf(geographicMapCellPosition), Inheritance.call(self, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, topRightGeographicMapCellPosition, velocityProperties, layer }));
        if (Object.same(geographicMapCellPosition, (jclinit_N69039: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N69039 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N69064: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N69064 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        }
        const bottomLeftGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getPositionBottomLeft", .{ geographicMapInterfaceArray, layer, x, y }));
        geographicMapCellPosition = Inheritance.upcast(@TypeOf(geographicMapCellPosition), Inheritance.call(self, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, bottomLeftGeographicMapCellPosition, velocityProperties, layer }));
        if (Object.same(geographicMapCellPosition, (jclinit_N69254: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N69254 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N69279: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N69279 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        }
        const bottomRightGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getPositionBottomRight", .{ geographicMapInterfaceArray, layer, x, y }));
        geographicMapCellPosition = Inheritance.upcast(@TypeOf(geographicMapCellPosition), Inheritance.call(self, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, bottomRightGeographicMapCellPosition, velocityProperties, layer }));
        if (Object.same(geographicMapCellPosition, (jclinit_N69469: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N69469 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
        } else {
        }
        return Inheritance.upcast(?*GeographicMapCellPosition, geographicMapCellPosition);
    }
    

    // throws Exception
    pub fn getGeographicMapCellPositionIfNotSolidBlockOrOffMap(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, geographicMapCellPosition: ?*GeographicMapCellPosition, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer) ?*GeographicMapCellPosition {
        _ = velocityProperties;
        _ = layer;
        if (!Object.same(geographicMapCellPosition, (jclinit_N69714: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N69714 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            const possibleStepGeographicMapCellPosition: ?*GeographicMapCellPosition = geographicMapCellPosition;
            const tiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.receiver(geographicMapInterfaceArray[@intCast(0)].?, "getAllBinaryTiledLayer").getAllBinaryTiledLayer());
            if (Inheritance.arithmetic(.greater, Inheritance.receiver(possibleStepGeographicMapCellPosition.?, "getColumn").getColumn(), 0) and Inheritance.arithmetic(.greater, Inheritance.receiver(possibleStepGeographicMapCellPosition.?, "getRow").getRow(), 0) and Inheritance.arithmetic(.less, Inheritance.receiver(possibleStepGeographicMapCellPosition.?, "getColumn").getColumn(), Inheritance.receiver(tiledLayer.?, "getColumns").getColumns()) and Inheritance.arithmetic(.less, Inheritance.receiver(possibleStepGeographicMapCellPosition.?, "getRow").getRow(), Inheritance.receiver(tiledLayer.?, "getRows").getRows())) {
                _ = Inheritance.call(self.geographicMapBehavior.?, "getCellTypeAt", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition });
                const hasSolidBlock: bool = Inheritance.call(self, "hasSolidBlock", .{ geographicMapInterfaceArray, geographicMapCellTypeArray });
                const hasOffMap: bool = Inheritance.call(self, "isOffMap", .{ geographicMapInterfaceArray, geographicMapCellTypeArray });
                if (hasSolidBlock or hasOffMap) {
                    self.previousGeographicMapCellPosition = Inheritance.upcast(@TypeOf(self.previousGeographicMapCellPosition), (jclinit_N70258: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N70258 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
                    return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N70283: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N70283 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
                } else {
                    self.previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition;
                    return Inheritance.upcast(?*GeographicMapCellPosition, possibleStepGeographicMapCellPosition);
                }
            }
        } else {
        }
        self.previousGeographicMapCellPosition = Inheritance.upcast(@TypeOf(self.previousGeographicMapCellPosition), (jclinit_N70339: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N70339 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N70364: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N70364 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
    }
    

    // throws Exception
    pub fn moveAndLand(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, geographicMapCellPosition: ?*GeographicMapCellPosition, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer, x: i32, y: i32) void {
        _ = velocityProperties;
        _ = &self;
        if (!Object.same(geographicMapCellPosition, (jclinit_N70581: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N70581 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            const topViewCharacterInterface: ?*TopViewCharacterInterface = Inheritance.upcast(?*TopViewCharacterInterface, (Inheritance.cast(?*TopViewCharacterInterface, layer)));
            _ = Inheritance.call(topViewCharacterInterface.?, "terrainMove", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, x, y });
        } else {
        }
    }
    

    // throws Exception
    pub fn move(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer, x: i32, y: i32) bool {
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y }));
        _ = Inheritance.call(self, "moveAndLand", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y });
        if (Object.same(geographicMapCellPosition, (jclinit_N71135: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N71135 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            return false;
        } else {
            return true;
        }
    }
    

    // throws Exception
    pub fn left(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer) void {
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getLeftPosition", .{ geographicMapInterfaceArray, layer }));
        if (!Object.same(geographicMapCellPosition, (jclinit_N71459: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N71459 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            const possibleStepGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.receiver(geographicMapInterfaceArray[@intCast(0)].?, "getGeographicMapCellPositionFactory").getGeographicMapCellPositionFactory().?, "getAt", .{ Inheritance.receiver(geographicMapCellPosition.?, "getColumn").getColumn(), Inheritance.arithmetic(.subtract, Inheritance.receiver(geographicMapCellPosition.?, "getRow").getRow(), 1) }));
            _ = Inheritance.call(self.geographicMapBehavior.?, "getCellTypeAt", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition });
            const hasSolidBlock: bool = Inheritance.call(self, "hasSolidBlock", .{ geographicMapInterfaceArray, geographicMapCellTypeArray });
            if (hasSolidBlock) {
                if (self.autoStepBlocks) {
                    const topViewCharacterInterface: ?*TopViewCharacterInterface = Inheritance.upcast(?*TopViewCharacterInterface, (Inheritance.cast(?*TopViewCharacterInterface, layer)));
                    _ = topViewCharacterInterface.?.leftp();
                } else {
                    _ = Inheritance.call(Inheritance.receiver(velocityProperties.?, "getVelocityXBasicDecimalP").getVelocityXBasicDecimalP().?, "setint", .{ 0 });
                }
            } else {
                const topViewCharacterInterface: ?*TopViewCharacterInterface = Inheritance.upcast(?*TopViewCharacterInterface, (Inheritance.cast(?*TopViewCharacterInterface, layer)));
                _ = topViewCharacterInterface.?.leftp();
            }
        }
    }
    

    // throws Exception
    pub fn right(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, geographicMapCellTypeArray: []?*GeographicMapCellType, velocityProperties: ?*VelocityProperties, layer: ?*AllBinaryLayer) void {
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getRightPosition", .{ geographicMapInterfaceArray, layer }));
        if (!Object.same(geographicMapCellPosition, (jclinit_N72185: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N72185 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            const possibleStepGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.receiver(geographicMapInterfaceArray[@intCast(0)].?, "getGeographicMapCellPositionFactory").getGeographicMapCellPositionFactory().?, "getAt", .{ Inheritance.receiver(geographicMapCellPosition.?, "getColumn").getColumn(), Inheritance.arithmetic(.subtract, Inheritance.receiver(geographicMapCellPosition.?, "getRow").getRow(), 1) }));
            _ = Inheritance.call(self.geographicMapBehavior.?, "getCellTypeAt", .{ geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition });
            const hasSolidBlock: bool = Inheritance.call(self, "hasSolidBlock", .{ geographicMapInterfaceArray, geographicMapCellTypeArray });
            if (hasSolidBlock) {
                if (self.autoStepBlocks) {
                    const topViewCharacterInterface: ?*TopViewCharacterInterface = Inheritance.upcast(?*TopViewCharacterInterface, (Inheritance.cast(?*TopViewCharacterInterface, layer)));
                    _ = topViewCharacterInterface.?.rightp();
                } else {
                    _ = Inheritance.call(Inheritance.receiver(velocityProperties.?, "getVelocityXBasicDecimalP").getVelocityXBasicDecimalP().?, "setint", .{ 0 });
                }
            } else {
                const topViewCharacterInterface: ?*TopViewCharacterInterface = Inheritance.upcast(?*TopViewCharacterInterface, (Inheritance.cast(?*TopViewCharacterInterface, layer)));
                _ = topViewCharacterInterface.?.rightp();
            }
        }
    }
};

