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
// package org.allbinary.media.graphics.geography.map.drop

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const CellPosition = @import("org/allbinary/graphics/CellPosition.zig").CellPosition;
const CellPositionFactory = @import("org/allbinary/graphics/CellPositionFactory.zig").CellPositionFactory;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;

pub const DropCellPositionHistory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    cellPositionFactory: ?*CellPositionFactory = null,
    positionList: ?*BasicArrayList = null,
    layerList: ?*BasicArrayList = null,
    var SINGLETON: ?*DropCellPositionHistory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = DropCellPositionHistory.create();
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
        this.cellPositionFactory = Inheritance.upcast(?*CellPositionFactory, CellPositionFactory.getInstance());
        this.positionList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.layerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
    

    pub fn getInstance() ?*DropCellPositionHistory {
        Self.jclinit();
        return Inheritance.upcast(?*DropCellPositionHistory, Inheritance.upcast(?*DropCellPositionHistory, DropCellPositionHistory.SINGLETON));
    }
    

    pub fn add(self: *Self, cellPosition: ?*CellPosition, layerInterface: ?*AllBinaryLayer) void {
        _ = Inheritance.call(self.positionList.?, "add", .{ cellPosition });
        _ = Inheritance.call(self.layerList.?, "add", .{ layerInterface });
    }
    

    pub fn addAll(self: *Self, list: ?*BasicArrayList, layerInterface: ?*AllBinaryLayer) void {
        {
            var index: i32 = Inheritance.call(list.?, "size", .{  }) - 1;
            while (index >= 0) : (index -= 1) {
            _ = Inheritance.call(self, "add", .{ Inheritance.cast(?*CellPosition, Inheritance.call(list.?, "get", .{ index })), layerInterface });
            }
        }
    }
    

    pub fn remove(self: *Self, cellPosition: ?*CellPosition) void {
        const index: i32 = Inheritance.call(self.positionList.?, "indexOf", .{ cellPosition });
        if (index >= 0) {
            _ = Inheritance.call(self.positionList.?, "removeAt", .{ index });
            _ = Inheritance.call(self.layerList.?, "removeAt", .{ index });
        }
    }
    

    pub fn removeAll(self: *Self, layerInterface: ?*AllBinaryLayer) void {
        var index: i32 = 0;
        while (index != -1) {
            index = Inheritance.call(self.layerList.?, "indexOf", .{ layerInterface });
            if (index >= 0) {
                _ = Inheritance.call(self.positionList.?, "removeAt", .{ index });
                _ = Inheritance.call(self.layerList.?, "removeAt", .{ index });
            }
        }
    }
    

    pub fn clear(self: *Self) void {
        _ = Inheritance.call(self.positionList.?, "clear", .{  });
        _ = Inheritance.call(self.layerList.?, "clear", .{  });
    }
    

    pub fn isCellPositionWithDrop(self: *Self, cellPosition: ?*CellPosition) bool {
        return Inheritance.call(self.positionList.?, "contains", .{ cellPosition });
    }
    

    pub fn anyCellPositionWithDrop(self: *Self, list: ?*BasicArrayList) bool {
        {
            var index: i32 = Inheritance.call(list.?, "size", .{  }) - 1;
            while (index >= 0) : (index -= 1) {
            if (Inheritance.call(self, "isCellPositionWithDrop", .{ Inheritance.cast(?*CellPosition, Inheritance.call(list.?, "get", .{ index })) })) {
                return true;
            }
            }
        }
        return false;
    }
    

    pub fn getCellPositionWithDrop(self: *Self, list: ?*BasicArrayList) ?*CellPosition {
        var cellPosition: ?*CellPosition = null;
        {
            var index: i32 = Inheritance.call(list.?, "size", .{  }) - 1;
            while (index >= 0) : (index -= 1) {
            cellPosition = Inheritance.upcast(@TypeOf(cellPosition), Inheritance.cast(?*CellPosition, Inheritance.call(list.?, "get", .{ index })));
            if (Inheritance.call(self, "isCellPositionWithDrop", .{ cellPosition })) {
                return Inheritance.upcast(?*CellPosition, cellPosition);
            }
            }
        }
        return Inheritance.upcast(?*CellPosition, Inheritance.upcast(?*CellPosition, Inheritance.fieldPointer(self.cellPositionFactory.?, "NONE").*));
    }
    

    pub fn getLayerInterface(self: *Self, cellPosition: ?*CellPosition) ?*AllBinaryLayer {
        const index: i32 = Inheritance.call(self.positionList.?, "indexOf", .{ cellPosition });
        if (index >= 0) {
            return Inheritance.upcast(?*AllBinaryLayer, Inheritance.upcast(?*AllBinaryLayer, Inheritance.cast(?*AllBinaryLayer, Inheritance.call(self.layerList.?, "get", .{ index }))));
        } else {
            return Inheritance.upcast(?*AllBinaryLayer, Inheritance.upcast(?*AllBinaryLayer, (jclinit_N67567: { Inheritance.clinit(AllBinaryLayer); break :jclinit_N67567 Inheritance.Declaring(AllBinaryLayer, "NULL_ALLBINARY_LAYER").NULL_ALLBINARY_LAYER; })));
        }
    }
};

