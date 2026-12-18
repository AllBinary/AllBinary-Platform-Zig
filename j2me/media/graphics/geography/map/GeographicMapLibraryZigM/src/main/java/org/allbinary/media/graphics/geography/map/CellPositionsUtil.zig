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
// package org.allbinary.media.graphics.geography.map

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const BasicArrayListS = @import("org/allbinary/util/BasicArrayListS.zig").BasicArrayListS;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const BasicGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.zig").BasicGeographicMapCellPositionFactory;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CellPositionsUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.CellPositionsUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    reusableSingleThreadedSurroundingList: ?*BasicArrayList = null,
    surroundArray: [][]i32 = &.{},
    var instance: ?*CellPositionsUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = CellPositionsUtil.create();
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
        this.reusableSingleThreadedSurroundingList = Inheritance.upcast(?*BasicArrayList, Inheritance.callStatic(BasicArrayListS, "create1", .{ 8 }));
        this.surroundArray = (allocator.dupe([]i32, &[_][]i32{ (allocator.dupe(i32, &[_]i32{ -1, -1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 0, -1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 1, -1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ -1, 1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 0, 1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 1, 1 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ 1, 0 }) catch unreachable), (allocator.dupe(i32, &[_]i32{ -1, 0 }) catch unreachable) }) catch unreachable);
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
    

    pub fn getInstance() ?*CellPositionsUtil {
        Self.jclinit();
        return Inheritance.upcast(?*CellPositionsUtil, Inheritance.upcast(?*CellPositionsUtil, CellPositionsUtil.instance));
    }
    

    // throws Exception
    pub fn getAll(self: *Self, geographicMapInterface: ?*BasicGeographicMap, topRightGeographicMapCellPosition: ?*GeographicMapCellPosition, columns: i32, rows: i32, reusableList: ?*BasicArrayList) ?*BasicArrayList {
        _ = &self;
        _ = Inheritance.call(reusableList.?, "clear", .{  });
        const geographicMapCellPositionFactory: ?*BasicGeographicMapCellPositionFactory = Inheritance.upcast(?*BasicGeographicMapCellPositionFactory, Inheritance.call(geographicMapInterface.?, "getGeographicMapCellPositionFactory", .{  }));
        const lastColumn: i32 = Inheritance.call(topRightGeographicMapCellPosition.?, "getColumn", .{  }) + columns;
        const lastRow: i32 = Inheritance.call(topRightGeographicMapCellPosition.?, "getRow", .{  }) + rows;
        if ((columns > 1 and Inheritance.arithmetic(.greater, lastColumn, Inheritance.call(Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }).?, "getColumns", .{  }))) or (rows > 1 and Inheritance.arithmetic(.greater, lastRow, Inheritance.call(Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }).?, "getRows", .{  })))) {
            return Inheritance.upcast(?*BasicArrayList, reusableList);
        }
        {
            var rowIndex: i32 = 0;
            while (rowIndex < rows) : (rowIndex += 1) {
            {
                var columnIndex: i32 = 0;
                while (columnIndex < columns) : (columnIndex += 1) {
                const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapCellPositionFactory.?, "getAt", .{ Inheritance.call(topRightGeographicMapCellPosition.?, "getColumn", .{  }) + columnIndex, Inheritance.call(topRightGeographicMapCellPosition.?, "getRow", .{  }) + rowIndex }));
                _ = Inheritance.call(reusableList.?, "add", .{ geographicMapCellPosition });
                }
            }
            }
        }
        return Inheritance.upcast(?*BasicArrayList, reusableList);
    }
    

    // throws Exception
    pub fn getAllSurrounding(self: *Self, geographicMapInterface: ?*BasicGeographicMap, occupyList: ?*BasicArrayList, reusableList: ?*BasicArrayList) ?*BasicArrayList {
        _ = Inheritance.call(reusableList.?, "clear", .{  });
        {
            var index: i32 = Inheritance.call(occupyList.?, "size", .{  }) - 1;
            while (index >= 0) : (index -= 1) {
            const layerGeographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.cast(?*GeographicMapCellPosition, Inheritance.call(occupyList.?, "get", .{ index })));
            const surroundingGeographicMapCellPositionList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getAllSurroundingAt", .{ geographicMapInterface, layerGeographicMapCellPosition, self.reusableSingleThreadedSurroundingList }));
            {
                var index2: i32 = Inheritance.call(surroundingGeographicMapCellPositionList.?, "size", .{  }) - 1;
                while (index2 >= 0) : (index2 -= 1) {
                const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.cast(?*GeographicMapCellPosition, Inheritance.call(surroundingGeographicMapCellPositionList.?, "get", .{ index2 })));
                if (!Inheritance.call(reusableList.?, "contains", .{ geographicMapCellPosition }) and !Inheritance.call(occupyList.?, "contains", .{ geographicMapCellPosition })) {
                    _ = Inheritance.call(reusableList.?, "add", .{ geographicMapCellPosition });
                }
                }
            }
            }
        }
        return Inheritance.upcast(?*BasicArrayList, reusableList);
    }
    

    // throws Exception
    pub fn getAllSurroundingAt(self: *Self, geographicMapInterface: ?*BasicGeographicMap, layerGeographicMapCellPosition: ?*GeographicMapCellPosition, reusableSurroundingList: ?*BasicArrayList) ?*BasicArrayList {
        _ = Inheritance.call(reusableSurroundingList.?, "clear", .{  });
        const geographicMapCellPositionFactory: ?*BasicGeographicMapCellPositionFactory = Inheritance.upcast(?*BasicGeographicMapCellPositionFactory, Inheritance.call(geographicMapInterface.?, "getGeographicMapCellPositionFactory", .{  }));
        const tiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }));
        var row: i32 = 0;
        var column: i32 = 0;
        {
            var index: i32 = 0;
            while (index < 8) : (index += 1) {
            column = Inheritance.plus(Inheritance.call(layerGeographicMapCellPosition.?, "getColumn", .{  }), self.surroundArray[@intCast(index)][@intCast(0)]);
            row = Inheritance.plus(Inheritance.call(layerGeographicMapCellPosition.?, "getRow", .{  }), self.surroundArray[@intCast(index)][@intCast(1)]);
            if (Inheritance.call(tiledLayer.?, "isOnTileLayer", .{ column, row })) {
                const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(geographicMapCellPositionFactory.?, "getAt", .{ column, row }));
                _ = Inheritance.call(reusableSurroundingList.?, "add", .{ geographicMapCellPosition });
            }
            }
        }
        return Inheritance.upcast(?*BasicArrayList, reusableSurroundingList);
    }
};

