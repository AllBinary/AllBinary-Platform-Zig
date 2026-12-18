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
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const PathFindingNodeCostInfoData = @import("org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoData.zig").PathFindingNodeCostInfoData;
const RaceTrackGeographicMapCellType = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.zig").RaceTrackGeographicMapCellType;
const RaceTrackGeographicMapCellTypeFactory = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory.zig").RaceTrackGeographicMapCellTypeFactory;

pub const EmptyRaceRaceTrackGeographicMapCellTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.racetrack.EmptyRaceRaceTrackGeographicMapCellTypeFactory";
    base: RaceTrackGeographicMapCellTypeFactory = undefined,
    var instanceC: ?*EmptyRaceRaceTrackGeographicMapCellTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instanceC = EmptyRaceRaceTrackGeographicMapCellTypeFactory.create();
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
        Inheritance.clinit(RaceTrackGeographicMapCellTypeFactory);
        staticInit();
    }
    

    pub fn getInstance() ?*EmptyRaceRaceTrackGeographicMapCellTypeFactory {
        Self.jclinit();
        return Inheritance.upcast(?*EmptyRaceRaceTrackGeographicMapCellTypeFactory, Inheritance.upcast(?*EmptyRaceRaceTrackGeographicMapCellTypeFactory, EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC));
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
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        Inheritance.fieldPointer(this, "EMPTY_CELL_TYPE").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "EMPTY_CELL_TYPE").*), Inheritance.callStatic(RaceTrackGeographicMapCellType, "create4", .{ Inheritance.fieldPointer(commonStrings.?, "EMPTY").*, 0, Inheritance.fieldPointer(PathFindingNodeCostInfoData.getInstance().?, "MAX_NODE_COST").*, 1 }));
        Inheritance.fieldPointer(this, "EASY_CELL_TYPE").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "EASY_CELL_TYPE").*), Inheritance.callStatic(RaceTrackGeographicMapCellType, "create4", .{ String.literal("Easy"), 19, 1, 0 }));
        Inheritance.fieldPointer(this, "FINISH_LINE_ROAD_CELL_TYPE").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "FINISH_LINE_ROAD_CELL_TYPE").*), Inheritance.fieldPointer(this, "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE").*);
        Inheritance.bindOverrides(this);
    }
};

