// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const ImageIO = @import("javax/imageio/ImageIO.zig").ImageIO;

pub const MediaIOUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.media.MediaIOUtil";
    var instance: ?*MediaIOUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = MediaIOUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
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
    

    pub fn getInstance() ?*MediaIOUtil {
        Self.jclinit();
        return Inheritance.upcast(?*MediaIOUtil, Inheritance.upcast(?*MediaIOUtil, MediaIOUtil.instance));
    }
    

    pub fn getReaderFormatNames(self: *Self) []?*String {
        _ = &self;
        return ImageIO.getReaderFormatNames();
    }
    

    pub fn getWriterFormatNames(self: *Self) []?*String {
        _ = &self;
        return ImageIO.getWriterFormatNames();
    }
};

