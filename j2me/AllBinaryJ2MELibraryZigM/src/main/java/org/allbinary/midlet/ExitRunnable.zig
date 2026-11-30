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
// package org.allbinary.midlet

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NullCanvas = @import("javax/microedition/lcdui/NullCanvas.zig").NullCanvas;
const Processor = @import("org/allbinary/canvas/Processor.zig").Processor;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const AllBinaryMidlet = @import("org/allbinary/midlet/AllBinaryMidlet.zig").AllBinaryMidlet;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ExitRunnable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.midlet.ExitRunnable";
    pub const java_virtual = true;
    pub const java_interfaces = .{ Runnable };
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    midlet: ?*AllBinaryMidlet = null,
    processor: ?*Processor = null,
    isProgress: bool = false,
    // Implements Runnable

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        
        
    }
    

    pub fn create3(midlet: ?*AllBinaryMidlet, processor: ?*Processor, isProgress: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(midlet, processor, isProgress);
        return this;
    }

    pub fn jinit3(this: *Self, midlet: ?*AllBinaryMidlet, processor: ?*Processor, isProgress: bool) void {
        _ = &this;
        this.initFields();
        this.midlet = midlet;
        this.isProgress = isProgress;
        this.processor = processor;
    }
    

    pub fn run(self: *Self) void {
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START_RUNNABLE").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
            _ = Inheritance.call(self.midlet.?, "destroyAppInRunnable", .{ false, self.isProgress });
            _ = Inheritance.call(self.midlet.?, "setDisplay", .{ (jclinit_N66200: { Inheritance.clinit(NullCanvas); break :jclinit_N66200 Inheritance.Declaring(NullCanvas, "NULL_CANVAS").NULL_CANVAS; }) });
            _ = Inheritance.call(self.midlet.?, "notifyDestroyed", .{  });
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "END_RUNNABLE").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
            _ = Inheritance.call(self.processor.?, "process", .{  });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
//             { // try
//                 _ = Inheritance.call(self.processor.?, "process", .{  });
//             }
//             // catch (Exception e2):
// //                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
    }
};

