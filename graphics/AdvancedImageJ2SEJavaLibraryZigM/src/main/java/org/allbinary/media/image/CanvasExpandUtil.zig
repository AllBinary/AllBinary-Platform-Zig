// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const BufferedImage = @import("java/awt/image/BufferedImage.zig").BufferedImage;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const ImageProcessedVisitor = @import("org/allbinary/media/image/ImageProcessedVisitor.zig").ImageProcessedVisitor;
const ImageProcessorInput = @import("org/allbinary/media/image/ImageProcessorInput.zig").ImageProcessorInput;
const ImageUtil = @import("org/allbinary/media/image/ImageUtil.zig").ImageUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CanvasExpandUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.CanvasExpandUtil";
    logUtil: ?*LogUtil = null,
    stringUtil: ?*StringUtil = null,
    var instance: ?*CanvasExpandUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = CanvasExpandUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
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
    

    pub fn getInstance() ?*CanvasExpandUtil {
        Self.jclinit();
        return Inheritance.upcast(?*CanvasExpandUtil, Inheritance.upcast(?*CanvasExpandUtil, CanvasExpandUtil.instance));
    }
    

    // throws Exception
    pub fn process(self: *Self, imageProcessorInput: ?*ImageProcessorInput, increaseX: i32, increaseY: i32, visitor: ?*ImageProcessedVisitor) void {
        const imageUtil: ?*ImageUtil = Inheritance.upcast(?*ImageUtil, ImageUtil.getInstance());
        const bufferedImageArray: []?*BufferedImage = imageProcessorInput.?.getBufferedImageArray();
        const subBufferedImageArray: []?*BufferedImage = array_N66020: { const array_N66020_array = allocator.alloc(?*BufferedImage, @intCast(@as(i32, @intCast(bufferedImageArray.len)))) catch unreachable; @memset(array_N66020_array, null); break :array_N66020 array_N66020_array; };
        const size: i32 = @as(i32, @intCast(bufferedImageArray.len));
        var bufferedImage: ?*BufferedImage = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            bufferedImage = Inheritance.upcast(@TypeOf(bufferedImage), bufferedImageArray[@intCast(index)]);
            subBufferedImageArray[@intCast(index)] = Inheritance.upcast(@TypeOf(subBufferedImageArray[@intCast(index)]), Inheritance.call(imageUtil.?, "createBufferedImage", .{ bufferedImage, bufferedImage.?.getWidth() + increaseX, bufferedImage.?.getHeight() + increaseY, false }));
            _ = Inheritance.call(visitor.?, "visit", .{ subBufferedImageArray[@intCast(index)], Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*, index });
            }
        }
    }
};

