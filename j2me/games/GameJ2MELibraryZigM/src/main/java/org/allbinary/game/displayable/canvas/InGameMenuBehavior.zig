// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
const DisplayChangeEvent = @import("org/allbinary/graphics/displayable/event/DisplayChangeEvent.zig").DisplayChangeEvent;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const BaseMenuBehavior = @import("org/allbinary/game/displayable/canvas/BaseMenuBehavior.zig").BaseMenuBehavior;
const GameCanvasNonBotPaintable = @import("org/allbinary/game/displayable/canvas/GameCanvasNonBotPaintable.zig").GameCanvasNonBotPaintable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const InGameMenuBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.displayable.canvas.InGameMenuBehavior";
    base: BaseMenuBehavior = undefined,
    var instanceC: ?*InGameMenuBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instanceC = InGameMenuBehavior.create();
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
        Inheritance.clinit(BaseMenuBehavior);
        staticInit();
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
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*InGameMenuBehavior {
        Self.jclinit();
        return Inheritance.upcast(?*InGameMenuBehavior, Inheritance.upcast(?*InGameMenuBehavior, InGameMenuBehavior.instanceC));
    }
    

    // throws Exception
    pub fn onDisplayChangeEvent(self: *Self, allBinaryGameCanvas: ?*AllBinaryGameCanvas, displayChangeEvent: ?*DisplayChangeEvent) void {
        _ = &self;
        _ = Inheritance.call(allBinaryGameCanvas.?, "updateMenuFromEvent", .{ displayChangeEvent });
    }
    

    pub fn initSpecialPaint(self: *Self, allBinaryGameCanvas: ?*AllBinaryGameCanvas) void {
        _ = &self;
        _ = Inheritance.call(allBinaryGameCanvas.?, "setNonBotPaintableP", .{ Inheritance.callStatic(GameCanvasNonBotPaintable, "create1", .{ allBinaryGameCanvas }) });
    }
    

    // throws Exception
    pub fn initMenu(self: *Self, allBinaryGameCanvas: ?*AllBinaryGameCanvas) void {
        _ = &self;
        _ = Inheritance.receiver(allBinaryGameCanvas.?, "initMenu2").initMenu2();
    }
    

    // throws Exception
    pub fn updateMenu(self: *Self, allBinaryGameCanvas: ?*AllBinaryGameCanvas) void {
        _ = &self;
        _ = Inheritance.receiver(allBinaryGameCanvas.?, "initMenu2").initMenu2();
    }
    

    // throws Exception
    pub fn popupMenu(self: *Self, allBinaryGameCanvas: ?*AllBinaryGameCanvas) void {
        _ = &self;
        _ = Inheritance.receiver(allBinaryGameCanvas.?, "popupMenu2").popupMenu2();
    }
    

    pub fn closeMenu(self: *Self, allBinaryGameCanvas: ?*AllBinaryGameCanvas) void {
        _ = &self;
        _ = Inheritance.receiver(allBinaryGameCanvas.?, "closeMenu2").closeMenu2();
    }
};

