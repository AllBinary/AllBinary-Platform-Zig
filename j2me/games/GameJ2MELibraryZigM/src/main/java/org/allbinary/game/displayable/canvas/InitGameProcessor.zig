//
// AllBinary Open License Version 1
// Copyright (c) 2026 AllBinary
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
const Processor = @import("org/allbinary/canvas/Processor.zig").Processor;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const InitGameProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.displayable.canvas.InitGameProcessor";
    base: Processor = undefined,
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
    

    // throws Exception
    pub fn process(self: *Self) void {
        if (Inheritance.receiverOf(ProgressCanvasFactory.getInstance().?, "isInGame").isInGame()) {
            _ = Inheritance.receiver(self.gameCanvas.?, "setProcessGameProcessorInit").setProcessGameProcessorInit();
        }
    }
};

