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
// package org.allbinary.android.input.api3

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Activity = @import("android/app/Activity.zig").Activity;
// const Context = @import("android/content/Context.zig").Context;
// const IBinder = @import("android/os/IBinder.zig").IBinder;
// const View = @import("android/view/View.zig").View;
// const InputMethodManager = @import("android/view/inputmethod/InputMethodManager.zig").InputMethodManager;
const ViewCompositeInterface = @import("org/allbinary/android/activity/ViewCompositeInterface.zig").ViewCompositeInterface;
const ForcedLogUtil = @import("org/allbinary/logic/communication/log/ForcedLogUtil.zig").ForcedLogUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const HideVirtualKeyboardRunnable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.android.input.api3.HideVirtualKeyboardRunnable";
    pub const java_interfaces = .{ Runnable };
    logUtil: ?*LogUtil = null,
    activity: ?*Activity = null,
    // Implements Runnable

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
    }
    

    pub fn create1(activity: ?*Activity) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(activity);
        return this;
    }

    pub fn jinit1(this: *Self, activity: ?*Activity) void {
        _ = &this;
        this.initFields();
        this.activity = activity;
    }
    

    pub fn run(self: *Self) void {
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        { // try
            const inputMethodManager: ?*InputMethodManager = Inheritance.upcast(?*InputMethodManager, Inheritance.cast(?*InputMethodManager, Inheritance.call(self.activity.?, "getSystemService", .{ (jclinit_N66101: { Inheritance.clinit(Context); break :jclinit_N66101 Inheritance.Declaring(Context, "INPUT_METHOD_SERVICE").INPUT_METHOD_SERVICE; }) })));
            const viewCompositeInterface: ?*ViewCompositeInterface = Inheritance.upcast(?*ViewCompositeInterface, Inheritance.cast(?*ViewCompositeInterface, self.activity));
            if (Object.isNull(viewCompositeInterface)) {
                _ = Inheritance.callStatic(ForcedLogUtil, "log", .{ String.literal("Activity Null"), self });
            }
            const view: ?*View = Inheritance.upcast(?*View, viewCompositeInterface.?.getView());
            if (Object.isNull(view.?.getWindowToken())) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window"), self, Inheritance.fieldPointer(commonStrings.?, "RUN").* });
                return;
            }
            const token: ?*IBinder = Inheritance.upcast(?*IBinder, view.?.getWindowToken());
            _ = Inheritance.call(inputMethodManager.?, "hideSoftInputFromWindow", .{ token, 0 });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "RUN").*, e });
    }
};

