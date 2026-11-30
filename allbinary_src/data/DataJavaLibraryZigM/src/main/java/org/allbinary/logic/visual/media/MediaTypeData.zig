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
// package org.allbinary.logic.visual.media

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const MediaTypeData = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.media.MediaTypeData";
    RESIZABLE_MEDIA: ?*String = null,
    NOT_RESIZABLE_MEDIA: ?*String = null,
    var instance: ?*MediaTypeData = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = MediaTypeData.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.RESIZABLE_MEDIA = String.literal("RESIZABLE_MEDIA");
        this.NOT_RESIZABLE_MEDIA = String.literal("NOT_RESIZABLE_MEDIA");
    }
    

    pub fn getInstance() ?*MediaTypeData {
        Self.jclinit();
        return Inheritance.upcast(?*MediaTypeData, Inheritance.upcast(?*MediaTypeData, MediaTypeData.instance));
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
};

