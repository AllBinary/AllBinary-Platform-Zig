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
// package org.allbinary.media.graphics.geography.map.racetrack.drop

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GroupCommonFactory = @import("org/allbinary/game/identification/GroupCommonFactory.zig").GroupCommonFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const Direction = @import("org/allbinary/direction/Direction.zig").Direction;
const DirectionFactory = @import("org/allbinary/direction/DirectionFactory.zig").DirectionFactory;
const BasicGroupFactory = @import("org/allbinary/game/identification/BasicGroupFactory.zig").BasicGroupFactory;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const LayerCoveringCellPositionsUtil = @import("org/allbinary/game/layer/geographic/map/LayerCoveringCellPositionsUtil.zig").LayerCoveringCellPositionsUtil;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const BasicGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.zig").BasicGeographicMapCellPositionFactory;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCellType = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellType.zig").GeographicMapCellType;
const GeographicMapDirectionUtil = @import("org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil.zig").GeographicMapDirectionUtil;
const SimpleGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.zig").SimpleGeographicMapCellPositionFactory;
const DropCellPositionGeneratorInterface = @import("org/allbinary/media/graphics/geography/map/drop/DropCellPositionGeneratorInterface.zig").DropCellPositionGeneratorInterface;
const DropCellPositionHistory = @import("org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.zig").DropCellPositionHistory;
const BaseRaceTrackGeographicMap = @import("org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap.zig").BaseRaceTrackGeographicMap;
const RaceTrackGeographicMapCellType = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.zig").RaceTrackGeographicMapCellType;
const RaceTrackGeographicMapCellTypeFactory = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory.zig").RaceTrackGeographicMapCellTypeFactory;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const RaceTrackAdjacentDropLayerFactory = @import("org/allbinary/media/graphics/geography/map/racetrack/drop/RaceTrackAdjacentDropLayerFactory.zig").RaceTrackAdjacentDropLayerFactory;
const RaceTrackDropCellPositionGenerator = @import("org/allbinary/media/graphics/geography/map/racetrack/drop/RaceTrackDropCellPositionGenerator.zig").RaceTrackDropCellPositionGenerator;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const RaceTrackAdjacentDropCellPositionGenerator = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropCellPositionGenerator";
    base: RaceTrackDropCellPositionGenerator = undefined,
    layerCoveringCellPositionsUtil: ?*LayerCoveringCellPositionsUtil = null,
    groupCommonFactory: ?*GroupCommonFactory = null,
    surroundingCellPositions: []?*GeographicMapCellPosition = &.{},
    hashtable: ?*ABHashtable = null,
    geographicMapDirectionUtil: ?*GeographicMapDirectionUtil = null,
    var SINGLETON: ?*RaceTrackAdjacentDropCellPositionGenerator = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = RaceTrackAdjacentDropCellPositionGenerator.create();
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
        Inheritance.clinit(RaceTrackDropCellPositionGenerator);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.layerCoveringCellPositionsUtil = Inheritance.upcast(?*LayerCoveringCellPositionsUtil, LayerCoveringCellPositionsUtil.getInstance());
        this.groupCommonFactory = Inheritance.upcast(?*GroupCommonFactory, GroupCommonFactory.getInstance());
        this.surroundingCellPositions = array_N66661: { const array_N66661_array = Inheritance.allocateArray(?*GeographicMapCellPosition, @intCast(4)) catch unreachable; @memset(array_N66661_array, null); break :array_N66661 array_N66661_array; };
        this.hashtable = Inheritance.upcast(?*ABHashtable, Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }));
        this.geographicMapDirectionUtil = Inheritance.upcast(?*GeographicMapDirectionUtil, GeographicMapDirectionUtil.getInstance());
    }
    

    pub fn getInstance() ?*DropCellPositionGeneratorInterface {
        Self.jclinit();
        return Inheritance.upcast(?*DropCellPositionGeneratorInterface, Inheritance.upcast(?*DropCellPositionGeneratorInterface, RaceTrackAdjacentDropCellPositionGenerator.SINGLETON));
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getFirstNonRoadAdjacentCellPosition(self: *Self, column: i32, row: i32) ?*GeographicMapCellPosition {
        var nonRoadGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N66741: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66741 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; }));
        const geographicMapCellPositionFactory: ?*BasicGeographicMapCellPositionFactory = Inheritance.upcast(?*BasicGeographicMapCellPositionFactory, Inheritance.call(Inheritance.fieldPointer(self, "raceTrackGeographicMap").*.?, "getGeographicMapCellPositionFactory", .{  }));
        self.surroundingCellPositions[@intCast(0)] = Inheritance.upcast(@TypeOf(self.surroundingCellPositions[@intCast(0)]), Inheritance.call(geographicMapCellPositionFactory.?, "getAt", .{ column, row - 1 }));
        self.surroundingCellPositions[@intCast(1)] = Inheritance.upcast(@TypeOf(self.surroundingCellPositions[@intCast(1)]), Inheritance.call(geographicMapCellPositionFactory.?, "getAt", .{ column, row + 1 }));
        self.surroundingCellPositions[@intCast(2)] = Inheritance.upcast(@TypeOf(self.surroundingCellPositions[@intCast(2)]), Inheritance.call(geographicMapCellPositionFactory.?, "getAt", .{ column - 1, row }));
        self.surroundingCellPositions[@intCast(3)] = Inheritance.upcast(@TypeOf(self.surroundingCellPositions[@intCast(3)]), Inheritance.call(geographicMapCellPositionFactory.?, "getAt", .{ column + 1, row }));
        const baseRaceTrackGeographicMap: ?*BaseRaceTrackGeographicMap = Inheritance.upcast(?*BaseRaceTrackGeographicMap, Inheritance.cast(?*BaseRaceTrackGeographicMap, Inheritance.fieldPointer(self, "raceTrackGeographicMap").*));
        const raceTrackGeographicMapCellTypeFactory: ?*RaceTrackGeographicMapCellTypeFactory = Inheritance.upcast(?*RaceTrackGeographicMapCellTypeFactory, Inheritance.cast(?*RaceTrackGeographicMapCellTypeFactory, Inheritance.call(baseRaceTrackGeographicMap.?, "getGeographicMapCellTypeFactory", .{  })));
        var geographicMapCellPosition: ?*GeographicMapCellPosition = null;
        var raceTrackGeographicMapCellType: ?*RaceTrackGeographicMapCellType = null;
        {
            var index: i32 = @as(i32, @intCast(self.surroundingCellPositions.len));
            while (value_N67479: { index -= 1; break :value_N67479 index; } >= 0) {
            geographicMapCellPosition = Inheritance.upcast(@TypeOf(geographicMapCellPosition), self.surroundingCellPositions[@intCast(index)]);
            raceTrackGeographicMapCellType = Inheritance.upcast(@TypeOf(raceTrackGeographicMapCellType), Inheritance.cast(?*RaceTrackGeographicMapCellType, Inheritance.call(Inheritance.fieldPointer(self, "raceTrackGeographicMap").*.?, "getCellTypeAt", .{ geographicMapCellPosition })));
            if (!Inheritance.call(raceTrackGeographicMapCellTypeFactory.?, "isPath", .{ raceTrackGeographicMapCellType })) {
                nonRoadGeographicMapCellPosition = geographicMapCellPosition;
                break;
            }
            }
        }
        return Inheritance.upcast(?*GeographicMapCellPosition, nonRoadGeographicMapCellPosition);
    }
    

    // throws Exception
    pub fn update(self: *Self, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager, geographicMapInterface: ?*BasicGeographicMap) void {
        _ = Inheritance.call(self.hashtable.?, "put", .{ (jclinit_N67739: { Inheritance.clinit(AllBinaryGameLayerManager); break :jclinit_N67739 Inheritance.Declaring(AllBinaryGameLayerManager, "ID").ID; }), allBinaryGameLayerManager });
        _ = Inheritance.callSuper(&self.base, "update", .{ allBinaryGameLayerManager, geographicMapInterface });
    }
    

    // throws Exception
    pub fn drop(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager, index: i32) void {
        const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.cast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.fieldPointer(self, "list").*.?, "get", .{ index })));
        const randomGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getFirstNonRoadAdjacentCellPosition", .{ Inheritance.call(geographicMapCellPosition.?, "getColumn", .{  }), Inheritance.call(geographicMapCellPosition.?, "getRow", .{  }) }));
        if (Object.isNull(randomGeographicMapCellPosition)) {
            return;
        }
        const dropCellPositionHistory: ?*DropCellPositionHistory = Inheritance.upcast(?*DropCellPositionHistory, DropCellPositionHistory.getInstance());
        if (!Inheritance.call(dropCellPositionHistory.?, "isCellPositionWithDrop", .{ geographicMapCellPosition })) {
            const direction: ?*Direction = Inheritance.upcast(?*Direction, Inheritance.call(self.geographicMapDirectionUtil.?, "getDirectionFromCellPositionToAdjacentCellPosition", .{ randomGeographicMapCellPosition, geographicMapCellPosition }));
            const objectCanBeNull: ?Object = Inheritance.upcast(?Object, Inheritance.call(self.hashtable.?, "get", .{ Inheritance.fieldPointer(self.groupCommonFactory.?, "ID").* }));
            if (!Object.isNull(objectCanBeNull)) {
            } else {
                _ = Inheritance.call(self.hashtable.?, "put", .{ Inheritance.fieldPointer(self.groupCommonFactory.?, "ID").*, Inheritance.fieldPointer(BasicGroupFactory.getInstance().?, "NONE_ARRAY").* });
            }
            _ = Inheritance.call(self.hashtable.?, "put", .{ Inheritance.fieldPointer(DirectionFactory.getInstance().?, "NAME").*, direction });
            const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(randomGeographicMapCellPosition.?, "getPoint", .{  }));
            const x: i32 = Inheritance.call(point.?, "getX", .{  });
            const y: i32 = Inheritance.call(point.?, "getY", .{  });
            const z: i32 = Inheritance.call(point.?, "getZ", .{  });
            const layerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(Inheritance.call(RaceTrackAdjacentDropLayerFactory.getInstance().?, "getRandomInstance", .{  }).?, "getNextInstance", .{ self.hashtable, x, y, z }));
            const baseRaceTrackGeographicMap: ?*BaseRaceTrackGeographicMap = Inheritance.upcast(?*BaseRaceTrackGeographicMap, Inheritance.cast(?*BaseRaceTrackGeographicMap, Inheritance.fieldPointer(self, "raceTrackGeographicMap").*));
            const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(self.layerCoveringCellPositionsUtil.?, "getAll", .{ baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, BasicArrayListD.create() }));
            if (Inheritance.call(dropCellPositionHistory.?, "anyCellPositionWithDrop", .{ list })) {
                return;
            }
            var geographicMapCellType: ?*GeographicMapCellType = null;
            {
                var index2: i32 = Inheritance.call(list.?, "size", .{  });
                while (value_N69192: { index2 -= 1; break :value_N69192 index2; } >= 0) {
                geographicMapCellType = Inheritance.upcast(@TypeOf(geographicMapCellType), Inheritance.call(Inheritance.fieldPointer(self, "raceTrackGeographicMap").*.?, "getCellTypeAt", .{ Inheritance.cast(?*GeographicMapCellPosition, Inheritance.call(list.?, "get", .{ index2 })) }));
                if (Inheritance.call(Inheritance.fieldPointer(self, "raceTrackGeographicMapCellTypeFactory").*.?, "isPath", .{ geographicMapCellType })) {
                    return;
                }
                }
            }
            _ = Inheritance.call(dropCellPositionHistory.?, "addAll", .{ list, layerInterface });
            _ = Inheritance.call(allBinaryLayerManager.?, "append", .{ layerInterface });
        }
    }
};

