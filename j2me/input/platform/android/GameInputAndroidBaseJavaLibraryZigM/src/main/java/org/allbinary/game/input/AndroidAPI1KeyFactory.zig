// Generated Code Do Not Modify
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const AndroidKeyFactory = @import("org/allbinary/game/input/AndroidKeyFactory.zig").AndroidKeyFactory;

pub const AndroidAPI1KeyFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.AndroidAPI1KeyFactory";
    base: AndroidKeyFactory = undefined,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(AndroidKeyFactory);
        staticInit();
    }
    

    pub fn getInstance() ?*AndroidAPI1KeyFactory {
        Self.jclinit();
        if (Object.same(AndroidAPI1KeyFactory.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            AndroidAPI1KeyFactory.instance = Inheritance.upcast(@TypeOf(AndroidAPI1KeyFactory.instance), AndroidAPI1KeyFactory.create());
        }
        return Inheritance.upcast(?*AndroidAPI1KeyFactory, Inheritance.upcast(?*AndroidAPI1KeyFactory, Inheritance.cast(?*AndroidAPI1KeyFactory, AndroidAPI1KeyFactory.instance)));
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
};

