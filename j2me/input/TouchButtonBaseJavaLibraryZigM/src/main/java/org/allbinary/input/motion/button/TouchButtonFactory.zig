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
// package org.allbinary.input.motion.button

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TouchButtonFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.TouchButtonFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    LIST: ?*BasicArrayList = null,
    list: ?*BasicArrayList = null,
    savedList: ?*BasicArrayList = null,
    saved: bool = false,
    var SINGLETON: ?*TouchButtonFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = TouchButtonFactory.create();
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
        this.LIST = Inheritance.upcast(?*BasicArrayList, Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }));
        this.list = this.LIST;
        this.savedList = this.LIST;
        this.saved = false;
    }
    

    pub fn getInstance() ?*TouchButtonFactory {
        Self.jclinit();
        return Inheritance.upcast(?*TouchButtonFactory, Inheritance.upcast(?*TouchButtonFactory, TouchButtonFactory.SINGLETON));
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
    

    pub fn defaultList(self: *Self) void {
        self.list = self.LIST;
        _ = Inheritance.call(self, "toggle", .{ false, self.LIST });
    }
    

    pub fn toggle(self: *Self, save: bool, list: ?*BasicArrayList) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        if (!Object.same(list, Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }))) {
            self.savedList = list;
            if (!self.saved) {
                self.list = self.savedList;
            }
        } else {
            if (save) {
                if (!self.saved) {
                    self.saved = true;
                    self.savedList = self.list;
                    self.list = self.LIST;
                } else {
                }
            } else {
                self.list = self.savedList;
                self.saved = false;
            }
        }
    }
    

    // throws Exception
    pub fn setList(self: *Self, list: ?*BasicArrayList) void {
        if (Object.isNull(list)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("Null List"))}); return; }
        }
        self.list = list;
    }
    

    pub fn getList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.list);
    }
};

