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
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
// const Activity = @import("android/app/Activity.zig").Activity;
const AndroidBasicTitleProgressBar = @import("org/allbinary/graphics/canvas/transition/progress/AndroidBasicTitleProgressBar.zig").AndroidBasicTitleProgressBar;
const ProgressCanvas = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.zig").ProgressCanvas;
const ProgressRunnable = @import("org/allbinary/graphics/canvas/transition/progress/ProgressRunnable.zig").ProgressRunnable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TitleProgressBarPortionSetProgressRunnable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarPortionSetProgressRunnable";
    base: ProgressRunnable = undefined,
    logUtil: ?*LogUtil = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }
    

    pub fn create2(midletActivity: ?*Activity, progressCanvas: ?*ProgressCanvas) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(midletActivity, progressCanvas);
        return this;
    }

    pub fn jinit2(this: *Self, midletActivity: ?*Activity, progressCanvas: ?*ProgressCanvas) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ midletActivity, progressCanvas });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn run(self: *Self) void {
        { // try
            const progressCanvas: ?*AndroidBasicTitleProgressBar = Inheritance.upcast(?*AndroidBasicTitleProgressBar, Inheritance.cast(?*AndroidBasicTitleProgressBar, Inheritance.fieldPointer(self, "progressCanvas").*));
            _ = Inheritance.call(Inheritance.fieldPointer(self, "midletActivity").*.?, "onSetProgress", .{ Inheritance.number(i32, (Inheritance.plus(Inheritance.receiver(Inheritance.fieldPointer(self, "progressCanvas").*.?, "getValue").getValue(), Inheritance.divide(Inheritance.receiver(Inheritance.fieldPointer(self, "progressCanvas").*.?, "getMaxValue").getMaxValue(), Inheritance.receiver(progressCanvas.?, "getPortion").getPortion())))), Inheritance.receiver(Inheritance.fieldPointer(self, "progressCanvas").*.?, "getText").getText() });
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "RUN").*, e });
    }
};

