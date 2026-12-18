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
// package org.allbinary.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;

pub const ImageTypeUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.ImageTypeUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    PNG: ?*String = null,
    JPG: ?*String = null,
    GIF: ?*String = null,
    list: ?*BasicArrayList = null,
    var SINGLETON: ?*ImageTypeUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = ImageTypeUtil.create();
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
        this.PNG = String.literal("png");
        this.JPG = String.literal("jpg");
        this.GIF = String.literal("gif");
        this.list = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        _ = Inheritance.call(this.list.?, "add", .{ this.JPG });
        _ = Inheritance.call(this.list.?, "add", .{ this.GIF });
        _ = Inheritance.call(this.list.?, "add", .{ this.PNG });
    }
    

    pub fn isSupported(self: *Self, mediaFileTypeParameter: ?*String) bool {
        var mediaFileType = mediaFileTypeParameter;
        mediaFileType = Inheritance.upcast(@TypeOf(mediaFileType), Inheritance.call(mediaFileType.?, "toLowerCase", .{  }));
        {
            var index: i32 = Inheritance.call(self.list.?, "size", .{  }) - 1;
            while (index >= 0) : (index -= 1) {
            const name: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.list.?, "get", .{ index })));
            if (Inheritance.call(mediaFileType.?, "compareTo", .{ name }) == 0) {
                return true;
            }
            }
        }
        return false;
    }
    

    pub fn getInstance() ?*ImageTypeUtil {
        Self.jclinit();
        return Inheritance.upcast(?*ImageTypeUtil, Inheritance.upcast(?*ImageTypeUtil, ImageTypeUtil.SINGLETON));
    }
};

