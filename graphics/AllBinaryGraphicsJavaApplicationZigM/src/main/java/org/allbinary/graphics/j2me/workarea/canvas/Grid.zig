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
// package org.allbinary.graphics.j2me.workarea.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;

pub const Grid = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.j2me.workarea.canvas.Grid";
    grid: ?*GPoint = null,
    isGridOn_Field: bool = false,
    isGridPossible_Field: bool = false,
    zoom: i32 = 0,
    isChanged: bool = false,

    fn initFields(this: *Self) void {
        
        this.isGridOn_Field = true;
        this.isGridPossible_Field = false;
        this.zoom = 3;
        this.isChanged = true;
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
    

    pub fn create1(grid: ?*Grid) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(grid);
        return this;
    }

    pub fn jinit1(this: *Self, grid: ?*Grid) void {
        _ = &this;
        this.initFields();
        this.grid = Inheritance.upcast(@TypeOf(this.grid), grid.?.grid);
        _ = Inheritance.call(this, "showGrid", .{ grid.?.isGridOn_Field });
        this.isGridPossible_Field = grid.?.isGridPossible_Field;
        _ = Inheritance.call(this, "setZoom", .{ grid.?.getZoom() });
    }
    

    pub fn isGridOn(self: *Self) bool {
        return self.isGridOn_Field;
    }
    

    pub fn isGridPossible(self: *Self) bool {
        return self.isGridPossible_Field;
    }
    

    pub fn getGrid(self: *Self) ?*GPoint {
        return Inheritance.upcast(?*GPoint, self.grid);
    }
    

    pub fn getZoom(self: *Self) i32 {
        return self.zoom;
    }
    

    pub fn showGrid(self: *Self, value: bool) void {
        self.isGridOn_Field = value;
    }
    

    pub fn setZoom(self: *Self, zoomParameter: i32) void {
        var zoom = zoomParameter;
        self.zoom = zoom;
        if (self.zoom < 1) {
            zoom = 1;
        }
        self.isChanged = true;
    }
};

