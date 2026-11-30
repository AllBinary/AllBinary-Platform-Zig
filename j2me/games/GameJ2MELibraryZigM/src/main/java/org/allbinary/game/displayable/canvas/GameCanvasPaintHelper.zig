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
// package org.allbinary.game.displayable.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const ProcessPaintable = @import("org/allbinary/graphics/paint/ProcessPaintable.zig").ProcessPaintable;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;

pub const GameCanvasPaintHelper = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.displayable.canvas.GameCanvasPaintHelper";
    base: ProcessPaintable = undefined,
    gameCanvas: ?*AllBinaryGameCanvas = null,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(gameCanvas: ?*AllBinaryGameCanvas) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(gameCanvas);
        return this;
    }

    pub fn jinit1(this: *Self, gameCanvas: ?*AllBinaryGameCanvas) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.gameCanvas = gameCanvas;
        Inheritance.bindOverrides(this);
    }
    

    pub fn process(self: *Self) void {
        _ = &self;
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.call(self.gameCanvas.?, "draw", .{ graphics });
    }
};

