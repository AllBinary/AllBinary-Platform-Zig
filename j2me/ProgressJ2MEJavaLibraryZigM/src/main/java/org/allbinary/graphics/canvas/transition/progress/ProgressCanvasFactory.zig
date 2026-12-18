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
// package org.allbinary.graphics.canvas.transition.progress

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const NullPaintable = @import("org/allbinary/graphics/paint/NullPaintable.zig").NullPaintable;
const PaintableInterface = @import("org/allbinary/graphics/paint/PaintableInterface.zig").PaintableInterface;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const ProgressCanvas = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.zig").ProgressCanvas;

pub const ProgressCanvasFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var PROGRESS_FORM_SCREEN: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        PROGRESS_FORM_SCREEN = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
    }
    

    pub fn getInstance() ?*ProgressCanvas {
        Self.jclinit();
        if (Object.same(ProgressCanvasFactory.PROGRESS_FORM_SCREEN, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            ProgressCanvasFactory.PROGRESS_FORM_SCREEN = Inheritance.upcast(@TypeOf(ProgressCanvasFactory.PROGRESS_FORM_SCREEN), Inheritance.callStatic(ProgressCanvas, "create3", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "BLACK").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "WHITE").* }));
        }
        return Inheritance.upcast(?*ProgressCanvas, Inheritance.upcast(?*ProgressCanvas, Inheritance.cast(?*ProgressCanvas, ProgressCanvasFactory.PROGRESS_FORM_SCREEN)));
    }
    

    pub fn getLazyInstance() ?*PaintableInterface {
        Self.jclinit();
        return Inheritance.upcast(?*PaintableInterface, NullPaintable.getInstance());
    }
};

