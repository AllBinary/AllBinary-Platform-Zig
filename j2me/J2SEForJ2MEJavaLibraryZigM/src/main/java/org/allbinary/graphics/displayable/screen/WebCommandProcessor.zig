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
// package org.allbinary.graphics.displayable.screen

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Desktop = @import("java/awt/Desktop.zig").Desktop;
const URI = @import("java/net/URI.zig").URI;
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const AboutCommandProcessor = @import("org/allbinary/graphics/displayable/screen/AboutCommandProcessor.zig").AboutCommandProcessor;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const WebCommandProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.displayable.screen.WebCommandProcessor";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    aboutCommandProcessor: ?*AboutCommandProcessor = null,
    list: ?*BasicArrayList = null,
    var instance: ?*WebCommandProcessor = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = WebCommandProcessor.create();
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
        this.aboutCommandProcessor = Inheritance.upcast(?*AboutCommandProcessor, AboutCommandProcessor.getInstance());
        this.list = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
    

    pub fn getInstance() ?*WebCommandProcessor {
        Self.jclinit();
        return Inheritance.upcast(?*WebCommandProcessor, Inheritance.upcast(?*WebCommandProcessor, WebCommandProcessor.instance));
    }
    

    pub fn process(self: *Self, midletCommandListener: ?*CommandListener, command: ?*Command, canvas: ?*Canvas) void {
        _ = midletCommandListener;
        _ = command;
        _ = canvas;
        { // try
            if (Desktop.isDesktopSupported() and Inheritance.call(Desktop.getDesktop().?, "isSupported", .{ (jclinit_N66146: { Inheritance.clinit(Desktop); break :jclinit_N66146 Desktop.Action; }).BROWSE })) {
                _ = Inheritance.call(Desktop.getDesktop().?, "browse", .{ Inheritance.callStatic(URI, "create1", .{ Inheritance.cast(?*String, Inheritance.call(self.list.?, "removeAt", .{ 0 })) }) });
            }
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "PROCESS").*, e });
    }
};

