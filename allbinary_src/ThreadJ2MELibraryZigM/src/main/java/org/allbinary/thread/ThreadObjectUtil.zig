// Generated Code Do Not Modify
// package org.allbinary.thread

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const NullPriorityRunnable = @import("org/allbinary/thread/NullPriorityRunnable.zig").NullPriorityRunnable;
const PriorityRunnable = @import("org/allbinary/thread/PriorityRunnable.zig").PriorityRunnable;
const Thread = @import("java/lang/Thread.zig").Thread;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ThreadObjectUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.thread.ThreadObjectUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    NULL_PRIORITY_RUNNABLE: ?*PriorityRunnable = null,
    var instance: ?*ThreadObjectUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ThreadObjectUtil.create();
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
        this.NULL_PRIORITY_RUNNABLE = Inheritance.upcast(?*PriorityRunnable, NullPriorityRunnable.create());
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
    

    pub fn getInstance() ?*ThreadObjectUtil {
        Self.jclinit();
        return Inheritance.upcast(?*ThreadObjectUtil, Inheritance.upcast(?*ThreadObjectUtil, ThreadObjectUtil.instance));
    }
    

    pub fn notifyObject(self: *Self, anyType: ?Object) void {
        _ = &self;
        _ = Object.monitor(anyType).notify();
    }
    

    // throws Exception
    pub fn waitObject(self: *Self, anyType: ?Object) void {
        _ = &self;
        _ = Object.monitor(anyType).wait(0);
    }
    

    // throws Exception
    pub fn waitObjectFor(self: *Self, anyType: ?Object, delay: i64) void {
        _ = &self;
        _ = Inheritance.call(TsUtil.getInstance().?, "waitFor", .{ anyType, delay });
    }
    

    pub fn processThread(self: *Self, runnable: ?*Runnable) void {
        _ = &self;
        const thread: ?*Thread = Inheritance.callStatic(Thread, "create1", .{ runnable });
        _ = Inheritance.call(thread.?, "start", .{  });
    }
};

