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
// package org.allbinary.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const MainFeatureFactory = @import("org/allbinary/game/configuration/feature/MainFeatureFactory.zig").MainFeatureFactory;
const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
const RunnableCanvas = @import("org/allbinary/canvas/RunnableCanvas.zig").RunnableCanvas;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const FullScreenUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.canvas.FullScreenUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*FullScreenUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = FullScreenUtil.create();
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
    

    pub fn getInstance() ?*FullScreenUtil {
        Self.jclinit();
        return Inheritance.upcast(?*FullScreenUtil, Inheritance.upcast(?*FullScreenUtil, FullScreenUtil.instance));
    }
    

    // throws Exception
    pub fn initOnRun(self: *Self, fullScreenInterface: ?*Canvas, commandListener: ?*CommandListener) void {
        _ = Inheritance.call((Inheritance.cast(?*RunnableCanvas, fullScreenInterface)).?, "waitOnNotify", .{ 0 });
        if (!Object.isNull(commandListener)) {
            _ = Inheritance.call(self, "init", .{ fullScreenInterface });
        }
    }
    

    pub fn init(self: *Self, fullScreenInterface: ?*Canvas) void {
        _ = &self;
        const mainFeatureFactory: ?*MainFeatureFactory = Inheritance.upcast(?*MainFeatureFactory, MainFeatureFactory.getInstance());
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(mainFeatureFactory.?, "FULL_SCREEN").* })) {
            _ = Inheritance.call(fullScreenInterface.?, "setFullScreenMode", .{ true });
        } else {
            _ = Inheritance.call(fullScreenInterface.?, "setFullScreenMode", .{ false });
        }
    }
    

    pub fn isScreenChange(self: *Self, isFullScreen: bool) bool {
        _ = &self;
        const mainFeatureFactory: ?*MainFeatureFactory = Inheritance.upcast(?*MainFeatureFactory, MainFeatureFactory.getInstance());
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(mainFeatureFactory.?, "FULL_SCREEN").* }) != isFullScreen) {
            return true;
        }
        return false;
    }
    

    pub fn isScreenChangeCanvas(self: *Self, fullScreenInterface: ?*Canvas) bool {
        return Inheritance.call(self, "isScreenChange", .{ Inheritance.call(fullScreenInterface.?, "isFullScreenMode", .{  }) });
    }
};

