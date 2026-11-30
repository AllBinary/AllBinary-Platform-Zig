// Generated Code Do Not Modify
// package org.allbinary

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const R = @import("org/allbinary/game/testgamedemo/R.zig").R;
const drawable = R.drawable;
const id = R.id;
const layout = R.layout;
const raw = R.raw;
const string = R.string;

pub const AndroidResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.AndroidResources";
    drawable: ?*drawable = null,
    id: ?*id = null,
    layout: ?*layout = null,
    raw: ?*raw = null,
    string: ?*string = null,
    var instance: ?*AndroidResources = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AndroidResources.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.drawable = drawable.create();
        this.id = id.create();
        this.layout = layout.create();
        this.raw = raw.create();
        this.string = string.create();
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
    

    pub fn getInstance() ?*AndroidResources {
        Self.jclinit();
        return Inheritance.upcast(?*AndroidResources, Inheritance.upcast(?*AndroidResources, AndroidResources.instance));
    }
};

