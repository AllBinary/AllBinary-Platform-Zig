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
// package org.allbinary.media.graphics.geography.map.racetrack

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const PathFindingInfo = @import("org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.zig").PathFindingInfo;
const PathFindingNode = @import("org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.zig").PathFindingNode;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const RaceTrackStartPointUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,

    pub fn create() *Self {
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
    pub fn get(geographicMapInterface: ?*BasicGeographicMap, pathFindingInfo: ?*PathFindingInfo, index: i32) ?*GPoint {
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(pathFindingInfo.?, "getStartPathFindingNodeList", .{  }));
        const startPathFindingNode: ?*PathFindingNode = Inheritance.upcast(?*PathFindingNode, Inheritance.cast(?*PathFindingNode, Inheritance.call(list.?, "get", .{ index })));
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.fieldPointer(startPathFindingNode.?, "geographicMapCellPosition").*);
        const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(geographicMapCellPosition.?, "getPoint", .{  }));
        return Inheritance.upcast(?*GPoint, Inheritance.call(PointFactory.getInstance().?, "createXY", .{ Inheritance.call(point.?, "getX", .{  }), Inheritance.plus(Inheritance.call(point.?, "getY", .{  }), Inheritance.call(Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }).?, "getHalfCellHeight", .{  })) }));
    }
};

