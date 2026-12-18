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
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const Layer = @import("org/allbinary/layer/Layer.zig").Layer;
const MathUtil = @import("org/allbinary/logic/math/MathUtil.zig").MathUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.zig").BasicGeographicMapCellPositionFactory;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCellPositionBaseFactory = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.zig").GeographicMapCellPositionBaseFactory;
const GeographicMapCellPositionFactoryInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.zig").GeographicMapCellPositionFactoryInterface;
const GeographicMapCellType = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellType.zig").GeographicMapCellType;
const GeographicMapCellTypeFactory = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.zig").GeographicMapCellTypeFactory;
const GeographicMapInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapInterface.zig").GeographicMapInterface;
const SimpleGeographicMap = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMap.zig").SimpleGeographicMap;
const SimpleGeographicMapCellPositionFactory = @import("org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.zig").SimpleGeographicMapCellPositionFactory;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicGeographicMap = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.BasicGeographicMap";
    pub const java_interfaces = .{ GeographicMapInterface };
    base: SimpleGeographicMap = undefined,
    mathUtil: ?*MathUtil = null,
    geographicMapCellPositionFactory: ?*BasicGeographicMapCellPositionFactory = null,
    geographicMapCellPositionFactoryInterface: ?*GeographicMapCellPositionFactoryInterface = null,
    geographicMapCellTypeFactory: ?*GeographicMapCellTypeFactory = null,
    // Implements GeographicMapInterface
    pub var NULL_BASIC_GEOGRAPHIC_MAP_ARRAY: []?*BasicGeographicMap = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = array_N65778: { const array_N65778_array = Inheritance.allocateArray(?*BasicGeographicMap, @intCast(0)) catch unreachable; @memset(array_N65778_array, null); break :array_N65778 array_N65778_array; };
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
        Inheritance.clinit(SimpleGeographicMap);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.mathUtil = Inheritance.upcast(?*MathUtil, MathUtil.getInstance());
        
        
        
    }
    

    pub fn create9(id: ?*Integer, name: ?*String, cellTypeIdToGeographicMapCellType: []i32, tiledLayer: ?*AllBinaryTiledLayer, foregroundBasicColor: ?*BasicColor, backgroundBasicColor: ?*BasicColor, geographicMapCellPositionFactoryInterface: ?*GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: ?*GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: ?*GeographicMapCellTypeFactory) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit9(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory);
        return this;
    }

    pub fn jinit9(this: *Self, id: ?*Integer, name: ?*String, cellTypeIdToGeographicMapCellType: []i32, tiledLayer: ?*AllBinaryTiledLayer, foregroundBasicColor: ?*BasicColor, backgroundBasicColor: ?*BasicColor, geographicMapCellPositionFactoryInterface: ?*GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: ?*GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: ?*GeographicMapCellTypeFactory) void {
        _ = &this;
        Inheritance.construct(&this.base, "create6", .{ id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor });
        this.initFields();
        this.geographicMapCellPositionFactoryInterface = geographicMapCellPositionFactoryInterface;
        this.geographicMapCellPositionFactory = Inheritance.upcast(@TypeOf(this.geographicMapCellPositionFactory), Inheritance.call(geographicMapCellPositionBaseFactory.?, "getInstance", .{ this }));
        this.geographicMapCellTypeFactory = geographicMapCellTypeFactory;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getCellPosition(self: *Self, direction: i32, oldGeographicMapCellPosition: ?*GeographicMapCellPosition) ?*GeographicMapCellPosition {
        switch (direction) {
            0 => {
                return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self.geographicMapCellPositionFactory.?, "getAt", .{ Inheritance.arithmetic(.subtract, Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }), 1), Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }) }));
            },
            1 => {
                return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self.geographicMapCellPositionFactory.?, "getAt", .{ Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }) + 1, Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }) }));
            },
            2 => {
                return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self.geographicMapCellPositionFactory.?, "getAt", .{ Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }), Inheritance.arithmetic(.subtract, Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }), 1) }));
            },
            3 => {
                return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self.geographicMapCellPositionFactory.?, "getAt", .{ Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }), Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }) + 1 }));
            },
            else => {
                std.debug.panic("java.lang.Exception: {s}", .{String.text(String.literal("Only Four Directions"))});
            },
        }
    }
    

    // throws Exception
    pub fn getCellPositionNoThrow(self: *Self, direction: i32, oldGeographicMapCellPosition: ?*GeographicMapCellPosition) ?*GeographicMapCellPosition {
        switch (direction) {
            0 => {
                if (Inheritance.arithmetic(.greater_equal, Inheritance.arithmetic(.subtract, Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }), 1), 0)) {
                    return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self.geographicMapCellPositionFactory.?, "getAt", .{ Inheritance.arithmetic(.subtract, Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }), 1), Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }) }));
                } else {
                    return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N66931: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N66931 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
                }
            },
            1 => {
                if (Inheritance.arithmetic(.less, Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }) + 1, Inheritance.call(Inheritance.call(self, "getAllBinaryTiledLayer", .{  }).?, "getColumns", .{  }))) {
                    return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self.geographicMapCellPositionFactory.?, "getAt", .{ Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }) + 1, Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }) }));
                } else {
                    return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N67101: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N67101 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
                }
            },
            2 => {
                if (Inheritance.arithmetic(.greater_equal, Inheritance.arithmetic(.subtract, Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }), 1), 0)) {
                    return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self.geographicMapCellPositionFactory.?, "getAt", .{ Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }), Inheritance.arithmetic(.subtract, Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }), 1) }));
                } else {
                    return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N67256: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N67256 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
                }
            },
            3 => {
                if (Inheritance.arithmetic(.less, Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }) + 1, Inheritance.call(Inheritance.call(self, "getAllBinaryTiledLayer", .{  }).?, "getRows", .{  }))) {
                    return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self.geographicMapCellPositionFactory.?, "getAt", .{ Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }), Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }) + 1 }));
                } else {
                    return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N67426: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N67426 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
                }
            },
            else => {
                return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N67532: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N67532 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
            },
        }
    }
    

    // throws Exception
    pub fn isOfFourDirections(self: *Self, oldGeographicMapCellPosition: ?*GeographicMapCellPosition, newGeographicMapCellPosition: ?*GeographicMapCellPosition) bool {
        {
            var index: i32 = 0;
            while (index < 4) : (index += 1) {
            if (Object.same(newGeographicMapCellPosition, Inheritance.call(self, "getCellPositionNoThrow", .{ index, oldGeographicMapCellPosition }))) {
                return true;
            }
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn getCellPositionAtXY(self: *Self, x: i32, y: i32) ?*GeographicMapCellPosition {
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(self, "getAllBinaryTiledLayer", .{  }));
        const i_column: i32 = Inheritance.call(self.mathUtil.?, "abs", .{ @divTrunc(x, Inheritance.call(allBinaryTiledLayer.?, "getCellHeight", .{  })) });
        const i_row: i32 = Inheritance.call(self.mathUtil.?, "abs", .{ @divTrunc(y, Inheritance.call(allBinaryTiledLayer.?, "getCellWidth", .{  })) });
        return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self.geographicMapCellPositionFactory.?, "getAt", .{ i_column, i_row }));
    }
    

    pub fn getCellPositionAtXYNoThrow(self: *Self, x: i32, y: i32) ?*GeographicMapCellPosition {
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(self, "getAllBinaryTiledLayer", .{  }));
        const i_column: i32 = Inheritance.call(self.mathUtil.?, "abs", .{ @divTrunc(x, Inheritance.call(allBinaryTiledLayer.?, "getCellHeight", .{  })) });
        const i_row: i32 = Inheritance.call(self.mathUtil.?, "abs", .{ @divTrunc(y, Inheritance.call(allBinaryTiledLayer.?, "getCellWidth", .{  })) });
        if (Inheritance.arithmetic(.greater, Inheritance.call(allBinaryTiledLayer.?, "getColumns", .{  }), i_column) and Inheritance.arithmetic(.greater, Inheritance.call(allBinaryTiledLayer.?, "getRows", .{  }), i_row)) {
            { // try
                return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self.geographicMapCellPositionFactory.?, "getAt", .{ i_column, i_row }));
            }
            // catch (Exception e):
//                 return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N68583: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N68583 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        } else {
            return Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.upcast(?*GeographicMapCellPosition, (jclinit_N68494: { Inheritance.clinit(SimpleGeographicMapCellPositionFactory); break :jclinit_N68494 Inheritance.Declaring(SimpleGeographicMapCellPositionFactory, "NULL_GEOGRAPHIC_MAP_CELL_POSITION").NULL_GEOGRAPHIC_MAP_CELL_POSITION; })));
        }
    }
    

    // throws Exception
    pub fn isOnMap(self: *Self, geographicMapCellPosition: ?*GeographicMapCellPosition) bool {
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(self, "getAllBinaryTiledLayer", .{  }));
        const i_column: i32 = Inheritance.call(geographicMapCellPosition.?, "getColumn", .{  });
        const i_row: i32 = Inheritance.call(geographicMapCellPosition.?, "getRow", .{  });
        if (Inheritance.arithmetic(.greater, Inheritance.call(allBinaryTiledLayer.?, "getColumns", .{  }), i_column) and Inheritance.arithmetic(.greater, Inheritance.call(allBinaryTiledLayer.?, "getRows", .{  }), i_row)) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn getCellPositionAtNoThrow(self: *Self, x: i32, y: i32, x2: i32, y2: i32, geographicMapCellPositionList: ?*BasicArrayList) ?*BasicArrayList {
        _ = Inheritance.call(geographicMapCellPositionList.?, "clear", .{  });
        const allBinaryTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(self, "getAllBinaryTiledLayer", .{  }));
        const i_columnMin: i32 = Inheritance.call(self.mathUtil.?, "abs", .{ @divTrunc(x, Inheritance.call(allBinaryTiledLayer.?, "getCellHeight", .{  })) });
        const i_rowMin: i32 = Inheritance.call(self.mathUtil.?, "abs", .{ @divTrunc(y, Inheritance.call(allBinaryTiledLayer.?, "getCellWidth", .{  })) });
        const i_columnMax: i32 = Inheritance.call(self.mathUtil.?, "abs", .{ @divTrunc(x2, Inheritance.call(allBinaryTiledLayer.?, "getCellHeight", .{  })) }) + 1;
        const i_rowMax: i32 = Inheritance.call(self.mathUtil.?, "abs", .{ @divTrunc(y2, Inheritance.call(allBinaryTiledLayer.?, "getCellWidth", .{  })) }) + 1;
        {
            var columnIndex: i32 = i_columnMin;
            while (columnIndex < i_columnMax) : (columnIndex += 1) {
            {
                var rowIndex: i32 = i_rowMin;
                while (rowIndex < i_rowMax) : (rowIndex += 1) {
                if (Inheritance.arithmetic(.greater, Inheritance.call(allBinaryTiledLayer.?, "getColumns", .{  }), columnIndex) and Inheritance.arithmetic(.greater, Inheritance.call(allBinaryTiledLayer.?, "getRows", .{  }), rowIndex)) {
                    _ = Inheritance.call(geographicMapCellPositionList.?, "add", .{ Inheritance.call(self.geographicMapCellPositionFactory.?, "getAt", .{ columnIndex, rowIndex }) });
                }
                }
            }
            }
        }
        return Inheritance.upcast(?*BasicArrayList, geographicMapCellPositionList);
    }
    

    // throws Exception
    pub fn getCellPositionsAt(self: *Self, layer: ?*Layer, currentCellPositionArray: [][]?*GeographicMapCellPosition, cellPositionArray: [][]?*GeographicMapCellPosition) bool {
        var hasChanged: bool = false;
        const size: i32 = @as(i32, @intCast(cellPositionArray.len));
        const size2: i32 = @as(i32, @intCast(cellPositionArray[@intCast(0)].len));
        const xPortion: i32 = Inheritance.divide(Inheritance.call(layer.?, "getXP", .{  }), (size - 1));
        const yPortion: i32 = Inheritance.divide(Inheritance.call(layer.?, "getYP", .{  }), (size - 1));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            {
                var index2: i32 = 0;
                while (index2 < size2) : (index2 += 1) {
                const x: i32 = xPortion * index;
                const y: i32 = yPortion * index;
                cellPositionArray[@intCast(index)][@intCast(index2)] = Inheritance.upcast(@TypeOf(cellPositionArray[@intCast(index)][@intCast(index2)]), Inheritance.call(self, "getCellPositionAtXY", .{ x, y }));
                if (!Object.same(currentCellPositionArray[@intCast(index)][@intCast(index2)], cellPositionArray[@intCast(index)][@intCast(index2)])) {
                    hasChanged = true;
                }
                }
            }
            }
        }
        return hasChanged;
    }
    

    // throws Exception
    pub fn getCellTypeAtXY(self: *Self, x: i32, y: i32) ?*GeographicMapCellType {
        const cellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(self, "getCellPositionAtXY", .{ x, y }));
        return Inheritance.upcast(?*GeographicMapCellType, Inheritance.call(self, "getCellTypeAt", .{ cellPosition }));
    }
    

    pub fn getGeographicMapCellPositionFactory(self: *Self) ?*BasicGeographicMapCellPositionFactory {
        return Inheritance.upcast(?*BasicGeographicMapCellPositionFactory, self.geographicMapCellPositionFactory);
    }
    

    pub fn getGeographicMapCellPositionFactoryInterface(self: *Self) ?*GeographicMapCellPositionFactoryInterface {
        return Inheritance.upcast(?*GeographicMapCellPositionFactoryInterface, self.geographicMapCellPositionFactoryInterface);
    }
    

    pub fn getGeographicMapCellTypeFactory(self: *Self) ?*GeographicMapCellTypeFactory {
        return Inheritance.upcast(?*GeographicMapCellTypeFactory, self.geographicMapCellTypeFactory);
    }
    

    pub fn getId(self: *Self) ?*Integer {
        return Inheritance.upcast(?*Integer, Inheritance.callSuper(&self.base, "getId", .{  }));
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.callSuper(&self.base, "getName", .{  }));
    }
    

    pub fn reset(self: *Self) void {
        _ = Inheritance.callSuper(&self.base, "reset", .{  });
    }
    

    pub fn getAllBinaryTiledLayer(self: *Self) ?*AllBinaryTiledLayer {
        return Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.callSuper(&self.base, "getAllBinaryTiledLayer", .{  }));
    }
    

    pub fn getCellTypeFromMapCellTypeInt(self: *Self, cellTypeId: i32) i32 {
        return Inheritance.callSuper(&self.base, "getCellTypeFromMapCellTypeInt", .{ cellTypeId });
    }
    

    // throws Exception
    pub fn getCellTypeAt(self: *Self, cellPosition: ?*GeographicMapCellPosition) ?*GeographicMapCellType {
        return Inheritance.upcast(?*GeographicMapCellType, Inheritance.callSuper(&self.base, "getCellTypeAt", .{ cellPosition }));
    }
    

    pub fn getForegroundBasicColor(self: *Self) ?*BasicColor {
        return Inheritance.upcast(?*BasicColor, Inheritance.callSuper(&self.base, "getForegroundBasicColor", .{  }));
    }
    

    pub fn getBackgroundBasicColor(self: *Self) ?*BasicColor {
        return Inheritance.upcast(?*BasicColor, Inheritance.callSuper(&self.base, "getBackgroundBasicColor", .{  }));
    }
};

