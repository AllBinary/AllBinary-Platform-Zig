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
const Layer = @import("org/allbinary/layer/Layer.zig").Layer;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasicGeographicMapUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    var instance: ?*BasicGeographicMapUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = BasicGeographicMapUtil.create();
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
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
    

    pub fn getInstance() ?*BasicGeographicMapUtil {
        Self.jclinit();
        return Inheritance.upcast(?*BasicGeographicMapUtil, Inheritance.upcast(?*BasicGeographicMapUtil, BasicGeographicMapUtil.instance));
    }
    

    // throws Exception
    pub fn getBorderingRow(self: *Self, direction: i32, oldGeographicMapCellPosition: ?*GeographicMapCellPosition) i32 {
        _ = &self;
        const LOCATION_CHANGE: i32 = 1;
        switch (direction) {
            0 => {
                return Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  });
            },
            1 => {
                return Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  });
            },
            2 => {
                return Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }) + LOCATION_CHANGE;
            },
            3 => {
                return Inheritance.arithmetic(.subtract, Inheritance.call(oldGeographicMapCellPosition.?, "getRow", .{  }), LOCATION_CHANGE);
            },
            else => {
                std.debug.panic("java.lang.Exception: {s}", .{String.text(String.literal("Only Four Directions"))});
            },
        }
    }
    

    // throws Exception
    pub fn getBorderingColumn(self: *Self, direction: i32, oldGeographicMapCellPosition: ?*GeographicMapCellPosition) i32 {
        _ = &self;
        const LOCATION_CHANGE: i32 = 1;
        switch (direction) {
            0 => {
                return Inheritance.arithmetic(.subtract, Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }), LOCATION_CHANGE);
            },
            1 => {
                return Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  }) + LOCATION_CHANGE;
            },
            2 => {
                return Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  });
            },
            3 => {
                return Inheritance.call(oldGeographicMapCellPosition.?, "getColumn", .{  });
            },
            else => {
                std.debug.panic("java.lang.Exception: {s}", .{String.text(String.literal("Only Four Directions"))});
            },
        }
    }
    

    // throws Exception
    pub fn isSameCellPosition(self: *Self, fromGeographicMapCellPosition: ?*GeographicMapCellPosition, toGeographicMapCellPosition: ?*GeographicMapCellPosition) bool {
        _ = &self;
        const fromColumn: i32 = Inheritance.call(fromGeographicMapCellPosition.?, "getColumn", .{  });
        const fromRow: i32 = Inheritance.call(fromGeographicMapCellPosition.?, "getRow", .{  });
        const goColumn: i32 = Inheritance.call(toGeographicMapCellPosition.?, "getColumn", .{  });
        const goRow: i32 = Inheritance.call(toGeographicMapCellPosition.?, "getRow", .{  });
        if (fromColumn == goColumn and fromRow == goRow) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn createAllBinaryTiledLayerArray(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap) []?*Layer {
        const tiledLayerArray: []?*Layer = array_N66856: { const array_N66856_array = Inheritance.allocateArray(?*Layer, @intCast(@as(i32, @intCast(geographicMapInterfaceArray.len)))) catch unreachable; @memset(array_N66856_array, null); break :array_N66856 array_N66856_array; };
        return Inheritance.call(self, "getAllBinaryTiledLayerArray", .{ geographicMapInterfaceArray, tiledLayerArray, 0 });
    }
    

    pub fn getAllBinaryTiledLayerArray(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, tiledLayerArray: []?*Layer, startIndex: i32) []?*Layer {
        _ = &self;
        var geographicMapInterface: ?*BasicGeographicMap = null;
        const size: i32 = @as(i32, @intCast(geographicMapInterfaceArray.len));
        var count: i32 = 0;
        {
            var index: i32 = size + startIndex;
            while (value_N67218: { index -= 1; break :value_N67218 index; } >= startIndex) {
            geographicMapInterface = Inheritance.upcast(@TypeOf(geographicMapInterface), geographicMapInterfaceArray[@intCast(index)]);
            tiledLayerArray[@intCast(value_N67172: { const value_N67172_value = count; count += 1; break :value_N67172 value_N67172_value; })] = Inheritance.upcast(@TypeOf(tiledLayerArray[@intCast(value_N67172: { const value_N67172_value = count; count += 1; break :value_N67172 value_N67172_value; })]), Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }));
            }
        }
        return tiledLayerArray;
    }
    

    pub fn move(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, dx: i32, dy: i32) void {
        _ = &self;
        var geographicMapInterface: ?*BasicGeographicMap = null;
        const size: i32 = @as(i32, @intCast(geographicMapInterfaceArray.len));
        {
            var index: i32 = size;
            while (value_N67583: { index -= 1; break :value_N67583 index; } >= 0) {
            geographicMapInterface = Inheritance.upcast(@TypeOf(geographicMapInterface), geographicMapInterfaceArray[@intCast(index)]);
            _ = Inheritance.call(Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }).?, "moveDXY", .{ dx, dy });
            }
        }
    }
    

    pub fn setPosition(self: *Self, geographicMapInterfaceArray: []?*BasicGeographicMap, x: i32, y: i32) void {
        _ = &self;
        var geographicMapInterface: ?*BasicGeographicMap = null;
        const size: i32 = @as(i32, @intCast(geographicMapInterfaceArray.len));
        {
            var index: i32 = size;
            while (value_N67928: { index -= 1; break :value_N67928 index; } >= 0) {
            geographicMapInterface = Inheritance.upcast(@TypeOf(geographicMapInterface), geographicMapInterfaceArray[@intCast(index)]);
            _ = Inheritance.call(Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }).?, "setPosition", .{ x, y, Inheritance.call(Inheritance.call(geographicMapInterface.?, "getAllBinaryTiledLayer", .{  }).?, "getZP", .{  }) });
            }
        }
    }
};

