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
// package org.allbinary.game.layer.geographic.map

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const SimpleGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.zig").SimpleGeographicMapCellPositionFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const LayerPartialCellPositionsUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil";
    var instance: ?*LayerPartialCellPositionsUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = LayerPartialCellPositionsUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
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
    }
    

    // throws Exception
    pub fn getAll(self: *Self, geographicMapInterface: ?*BasicGeographicMap, layerInterface: ?*AllBinaryLayer, reusableList: ?*BasicArrayList) ?*BasicArrayList {
        _ = &self;
        _ = reusableList.?.clear();
        const topLeftGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterface.?, "getCellPositionAtXYNoThrow", .{ Inheritance.receiver(layerInterface.?, "getXP").getXP(), Inheritance.receiver(layerInterface.?, "getYP").getYP() }));
        const topRightGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterface.?, "getCellPositionAtXYNoThrow", .{ Inheritance.plus(Inheritance.receiver(layerInterface.?, "getXP").getXP(), Inheritance.receiver(layerInterface.?, "getWidth").getWidth()), Inheritance.receiver(layerInterface.?, "getYP").getYP() }));
        const bottomLeftGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterface.?, "getCellPositionAtXYNoThrow", .{ Inheritance.receiver(layerInterface.?, "getXP").getXP(), Inheritance.plus(Inheritance.receiver(layerInterface.?, "getYP").getYP(), Inheritance.receiver(layerInterface.?, "getHeight").getHeight()) }));
        const bottomRightGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterface.?, "getCellPositionAtXYNoThrow", .{ Inheritance.plus(Inheritance.receiver(layerInterface.?, "getXP").getXP(), Inheritance.receiver(layerInterface.?, "getWidth").getWidth()), Inheritance.plus(Inheritance.receiver(layerInterface.?, "getYP").getYP(), Inheritance.receiver(layerInterface.?, "getHeight").getHeight()) }));
        if (!Object.same(topLeftGeographicMapCellPosition, (jclinit_N66256: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66256 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            _ = Inheritance.call(reusableList.?, "add", .{ topLeftGeographicMapCellPosition });
        }
        if (!Object.same(topRightGeographicMapCellPosition, (jclinit_N66331: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66331 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })) and !Object.same(topLeftGeographicMapCellPosition, topRightGeographicMapCellPosition)) {
            _ = Inheritance.call(reusableList.?, "add", .{ topRightGeographicMapCellPosition });
        }
        if (!Object.same(bottomLeftGeographicMapCellPosition, (jclinit_N66428: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66428 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })) and !Inheritance.call(reusableList.?, "contains", .{ bottomLeftGeographicMapCellPosition })) {
            _ = Inheritance.call(reusableList.?, "add", .{ bottomLeftGeographicMapCellPosition });
        }
        if (!Object.same(bottomRightGeographicMapCellPosition, (jclinit_N66536: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66536 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })) and !Inheritance.call(reusableList.?, "contains", .{ bottomRightGeographicMapCellPosition })) {
            _ = Inheritance.call(reusableList.?, "add", .{ bottomRightGeographicMapCellPosition });
        }
        return Inheritance.upcast(?*BasicArrayList, reusableList);
    }
    

    // throws Exception
    pub fn getAllDXY(self: *Self, geographicMapInterface: ?*BasicGeographicMap, layerInterface: ?*AllBinaryLayer, dx: i32, dy: i32, reusableList: ?*BasicArrayList) ?*BasicArrayList {
        _ = &self;
        _ = reusableList.?.clear();
        const topLeftGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterface.?, "getCellPositionAtXYNoThrow", .{ Inheritance.receiver(layerInterface.?, "getXP").getXP() + dx, Inheritance.receiver(layerInterface.?, "getYP").getYP() + dy }));
        const topRightGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterface.?, "getCellPositionAtXYNoThrow", .{ Inheritance.plus(Inheritance.receiver(layerInterface.?, "getXP").getXP(), Inheritance.receiver(layerInterface.?, "getWidth").getWidth()) + dx, Inheritance.receiver(layerInterface.?, "getYP").getYP() + dy }));
        const bottomLeftGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterface.?, "getCellPositionAtXYNoThrow", .{ Inheritance.receiver(layerInterface.?, "getXP").getXP() + dx, Inheritance.plus(Inheritance.receiver(layerInterface.?, "getYP").getYP(), Inheritance.receiver(layerInterface.?, "getHeight").getHeight()) + dy }));
        const bottomRightGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapInterface.?, "getCellPositionAtXYNoThrow", .{ Inheritance.plus(Inheritance.receiver(layerInterface.?, "getXP").getXP(), Inheritance.receiver(layerInterface.?, "getWidth").getWidth()) + dx, Inheritance.plus(Inheritance.receiver(layerInterface.?, "getYP").getYP(), Inheritance.receiver(layerInterface.?, "getHeight").getHeight()) + dy }));
        if (!Object.same(topLeftGeographicMapCellPosition, (jclinit_N67275: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N67275 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }))) {
            _ = Inheritance.call(reusableList.?, "add", .{ topLeftGeographicMapCellPosition });
        }
        if (!Object.same(topRightGeographicMapCellPosition, (jclinit_N67354: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N67354 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })) and !Object.same(topLeftGeographicMapCellPosition, topRightGeographicMapCellPosition)) {
            _ = Inheritance.call(reusableList.?, "add", .{ topRightGeographicMapCellPosition });
        }
        if (!Object.same(bottomLeftGeographicMapCellPosition, (jclinit_N67451: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N67451 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })) and !Inheritance.call(reusableList.?, "contains", .{ bottomLeftGeographicMapCellPosition })) {
            _ = Inheritance.call(reusableList.?, "add", .{ bottomLeftGeographicMapCellPosition });
        }
        if (!Object.same(bottomRightGeographicMapCellPosition, (jclinit_N67559: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N67559 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })) and !Inheritance.call(reusableList.?, "contains", .{ bottomRightGeographicMapCellPosition })) {
            _ = Inheritance.call(reusableList.?, "add", .{ bottomRightGeographicMapCellPosition });
        }
        return Inheritance.upcast(?*BasicArrayList, reusableList);
    }
    

    pub fn getInstance() ?*LayerPartialCellPositionsUtil {
        Self.jclinit();
        return Inheritance.upcast(?*LayerPartialCellPositionsUtil, Inheritance.upcast(?*LayerPartialCellPositionsUtil, LayerPartialCellPositionsUtil.instance));
    }
};

