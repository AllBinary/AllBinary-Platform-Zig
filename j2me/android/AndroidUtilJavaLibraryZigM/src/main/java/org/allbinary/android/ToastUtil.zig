// Generated Code Do Not Modify
// package org.allbinary.android

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Context = @import("android/content/Context.zig").Context;
// const View = @import("android/view/View.zig").View;
// const Toast = @import("android/widget/Toast.zig").Toast;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ToastUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.android.ToastUtil";
    logUtil: ?*LogUtil = null,
    var instance: ?*ToastUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ToastUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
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
    

    pub fn getInstance() ?*ToastUtil {
        Self.jclinit();
        return Inheritance.upcast(?*ToastUtil, Inheritance.upcast(?*ToastUtil, ToastUtil.instance));
    }
    

    pub fn makeToast(self: *Self, view: ?*View, context: ?*Context, message: ?*String, time: i32) void {
        _ = &self;
        _ = Inheritance.call(view.?, "post", .{ Inheritance.callStatic(MakeToast, "create3", .{ context, message, time }) });
    }
    //A member class instead of a local class using the method parameters since most of the converted languages do not have local classes.
    pub const MakeToast = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.android.MakeToast";
        pub const java_interfaces = .{ Runnable };
        context: ?*Context = null,
        string: ?*String = null,
        time: i32 = 0,
    // Implements Runnable

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
    }
        

        pub fn create3(context: ?*Context, string: ?*String, time: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(context, string, time);
            return this;
        }

        pub fn jinit3(this: *Self1, context: ?*Context, string: ?*String, time: i32) void {
            _ = &this;
            this.initFields();
            this.context = context;
            this.string = string;
            this.time = time;
        }
        

        pub fn run(self: *Self1) void {
            const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance()); _ = logUtil;
            { // try
                _ = Inheritance.receiverOf(Inheritance.callStatic(Toast, "makeText", .{ self.context, self.string, self.time }).?, "show").show();
            }
            // catch (Exception e):
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                 _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "RUN").*, e });
        }
    };
};

