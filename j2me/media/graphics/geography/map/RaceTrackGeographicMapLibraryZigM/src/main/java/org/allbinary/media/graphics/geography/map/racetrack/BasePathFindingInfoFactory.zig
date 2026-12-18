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
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCellTypeFactory = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.zig").GeographicMapCellTypeFactory;
const PathFindingInfo = @import("org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.zig").PathFindingInfo;
const PathFindingNode = @import("org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.zig").PathFindingNode;
const GeographicMapCellPositionFactoryInitVisitorInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInitVisitorInterface.zig").GeographicMapCellPositionFactoryInitVisitorInterface;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const RaceTrackRoadsGeographicMapCellHistoryFactory = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory.zig").RaceTrackRoadsGeographicMapCellHistoryFactory;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const BasePathFindingInfoFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }

    pub fn create() *Self {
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
    pub fn init(self: *Self, geographicMapInterface: ?*BasicGeographicMap, pathFindingInfo: ?*PathFindingInfo, mapArray: [][]i32) void {
        // Java local class RaceTrackGeographicMapCellPositionFactoryInitVisitor is declared with the class
        _ = Inheritance.call(Inheritance.call(geographicMapInterface.?, "getGeographicMapCellPositionFactory", .{  }).?, "visit", .{ Inheritance.createInner(RaceTrackGeographicMapCellPositionFactoryInitVisitor, "create4", .{ self, geographicMapInterface, pathFindingInfo, mapArray }, self) });
    }
    

    // throws Exception
    pub fn addStartPathFindingNode(self: *Self, pathFindingInfo: ?*PathFindingInfo, startGeographicMapCellPosition: ?*GeographicMapCellPosition) void {
        _ = &self;
        _ = Inheritance.call(pathFindingInfo.?, "addStartPathFindingNode", .{ Inheritance.callStatic(PathFindingNode, "create2", .{ Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*, startGeographicMapCellPosition }) });
    }
    

    // throws Exception
    pub fn addEndPathFindingNode(self: *Self, pathFindingInfo: ?*PathFindingInfo, endGeographicMapCellPosition: ?*GeographicMapCellPosition) void {
        _ = &self;
        _ = Inheritance.call(pathFindingInfo.?, "addEndPathFindingNode", .{ Inheritance.callStatic(PathFindingNode, "create2", .{ Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*, endGeographicMapCellPosition }) });
    }
    

    // throws Exception
    pub fn getInstancePathFindingInfo(self: *Self, geographicMapInterface: ?*BasicGeographicMap, graphArray: [][]i32) ?*PathFindingInfo {
        _ = geographicMapInterface;
        _ = graphArray;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }

            const RaceTrackGeographicMapCellPositionFactoryInitVisitor = struct {
            const Self1 = @This();
            pub const java_name = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellPositionFactoryInitVisitor";
            pub const java_virtual = true;
            pub const java_interfaces = .{ GeographicMapCellPositionFactoryInitVisitorInterface };
            jdynamic: ?Object = null,
            jouter: ?*Self = null,
            startLineId: i32 = 0,
            finishLineId: i32 = 0,
            pathFindingInfoFactory: ?*BasePathFindingInfoFactory = null,
            geographicMapInterface: ?*BasicGeographicMap = null,
            pathFindingInfo: ?*PathFindingInfo = null,
            mapArray: [][]i32 = &.{},
    // Implements GeographicMapCellPositionFactoryInitVisitorInterface

    fn initFields(this: *Self1) void {
        _ = this;
                
                
                
                
                
                
    }
            

            pub fn create4(pathFindingInfoFactory: ?*BasePathFindingInfoFactory, geographicMapInterface: ?*BasicGeographicMap, pathFindingInfo: ?*PathFindingInfo, mapArray: [][]i32) *Self1 {
                const this = allocator.create(Self1) catch unreachable;
                this.* = .{};
                Inheritance.setDynamic(this);
                this.jinit4(pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray);
                return this;
            }

            pub fn jinit4(this: *Self1, pathFindingInfoFactory: ?*BasePathFindingInfoFactory, geographicMapInterface: ?*BasicGeographicMap, pathFindingInfo: ?*PathFindingInfo, mapArray: [][]i32) void {
                _ = &this;
                this.initFields();
                this.pathFindingInfoFactory = pathFindingInfoFactory;
                this.geographicMapInterface = geographicMapInterface;
                this.pathFindingInfo = pathFindingInfo;
                this.mapArray = mapArray;
                const raceTrackGeographicMapCellTypeFactory: ?*GeographicMapCellTypeFactory = Inheritance.upcast(?*GeographicMapCellTypeFactory, Inheritance.call(geographicMapInterface.?, "getGeographicMapCellTypeFactory", .{  }));
                this.startLineId = Inheritance.call(raceTrackGeographicMapCellTypeFactory.?, "getStartType", .{  });
                this.finishLineId = Inheritance.call(raceTrackGeographicMapCellTypeFactory.?, "getEndType", .{  });
            }
            

            // throws Exception
            pub fn visit(self: *Self1, tiledLayer: ?*AllBinaryTiledLayer, cellPosition: ?*GeographicMapCellPosition) void {
                const row: i32 = Inheritance.call(cellPosition.?, "getRow", .{  });
                const column: i32 = Inheritance.call(cellPosition.?, "getColumn", .{  });
                { // try
                    const cellTypeId: i32 = self.mapArray[@intCast(row)][@intCast(column)];
                    const geographicCellType: i32 = Inheritance.call(self.geographicMapInterface.?, "getCellTypeFromMapCellTypeInt", .{ cellTypeId });
                    if (geographicCellType == self.startLineId) {
                        _ = Inheritance.call(self.pathFindingInfoFactory.?, "addStartPathFindingNode", .{ self.pathFindingInfo, cellPosition });
                    }
                    if (geographicCellType == self.finishLineId) {
                        if (geographicCellType == self.startLineId) {
                            _ = Inheritance.call(self.pathFindingInfoFactory.?, "addEndPathFindingNode", .{ self.pathFindingInfo, Inheritance.call(Inheritance.call(self.geographicMapInterface.?, "getGeographicMapCellPositionFactoryInterface", .{  }).?, "getInstance", .{ self.geographicMapInterface, Inheritance.call(cellPosition.?, "getColumn", .{  }), Inheritance.call(cellPosition.?, "getRow", .{  }), Inheritance.call(tiledLayer.?, "getColumns", .{  }), Inheritance.call(tiledLayer.?, "getRows", .{  }), Inheritance.call(tiledLayer.?, "getCellWidth", .{  }), Inheritance.call(tiledLayer.?, "getCellHeight", .{  }) }) });
                        } else {
                            _ = Inheritance.call(self.pathFindingInfoFactory.?, "addEndPathFindingNode", .{ self.pathFindingInfo, cellPosition });
                        }
                    }
                    const raceTrackGeographicMapCellTypeFactory: ?*GeographicMapCellTypeFactory = Inheritance.upcast(?*GeographicMapCellTypeFactory, Inheritance.call(self.geographicMapInterface.?, "getGeographicMapCellTypeFactory", .{  }));
                    const geographicMapCellTypeFactory: ?*GeographicMapCellTypeFactory = Inheritance.upcast(?*GeographicMapCellTypeFactory, GeographicMapCellTypeFactory.getInstance());
                    if (Inheritance.call(raceTrackGeographicMapCellTypeFactory.?, "isPath", .{ Inheritance.call(geographicMapCellTypeFactory.?, "get", .{ geographicCellType }) })) {
                        _ = Inheritance.call(RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().?, "track", .{ cellPosition });
                    } else {
                    }
                }
                // catch (Exception e):
//                     const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance()); _ = commonSeps;
//                     _ = Inheritance.call(self.pathFindingInfoFactory.?.logUtil.?, "put", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(commonSeps.?, "BRACKET_OPEN").* }).?, "appendint", .{ row }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "BRACKET_CLOSE").* }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "BRACKET_OPEN").* }).?, "appendint", .{ column }).?, "append", .{ String.literal("] in [") }).?, "appendint", .{ @as(i32, @intCast(self.mapArray.len)) }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "BRACKET_CLOSE").* }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "BRACKET_OPEN").* }).?, "appendint", .{ @as(i32, @intCast(self.mapArray[@intCast(0)].len)) }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "BRACKET_CLOSE").* }))), self, String.literal("visit"), e });
//                     std.debug.panic("{any}", .{e});
            }
        };
};

