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
// package org.allbinary.input.automation.module

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const BufferedImage = @import("java/awt/image/BufferedImage.zig").BufferedImage;
const MotionRectangleConstraintsInterface = @import("org/allbinary/media/image/comparison/motion/MotionRectangleConstraintsInterface.zig").MotionRectangleConstraintsInterface;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const MotionRectangleConstraints = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.module.MotionRectangleConstraints";
    minDimension: ?*Dimension = null,
    maxDimension: ?*Dimension = null,
    maxMotionRectangles: i32 = 0,
    minArea: i32 = 0,
    // Implements MotionRectangleConstraintsInterface

    fn initFields(this: *Self) void {
        this.minDimension = null;
        this.maxDimension = null;
        this.maxMotionRectangles = 0;
        this.minArea = 0;
    }
    

    pub fn create() *Self {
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
    

    pub fn getMinDimension(self: *Self) ?*Dimension {
        return Inheritance.upcast(?*Dimension, self.minDimension);
    }
    

    pub fn getMaxDimension(self: *Self) ?*Dimension {
        return Inheritance.upcast(?*Dimension, self.maxDimension);
    }
    

    pub fn isTooSmall(self: *Self, rectangle: ?*Rectangle) bool {
        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(rectangle.?, "width").*, Inheritance.fieldPointer(self.getMinDimension().?, "width").*) or Inheritance.arithmetic(.less, Inheritance.fieldPointer(rectangle.?, "height").*, Inheritance.fieldPointer(self.getMinDimension().?, "height").*)) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn isAreaTooSmall(self: *Self, rectangle: ?*Rectangle) bool {
        if (Inheritance.arithmetic(.less, Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(rectangle.?, "width").*, Inheritance.fieldPointer(rectangle.?, "height").*), self.getMinArea())) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn isTooBig(self: *Self, rectangle: ?*Rectangle) bool {
        if (Inheritance.arithmetic(.greater, Inheritance.fieldPointer(rectangle.?, "width").*, Inheritance.fieldPointer(self.getMaxDimension().?, "width").*) or Inheritance.arithmetic(.greater, Inheritance.fieldPointer(rectangle.?, "height").*, Inheritance.fieldPointer(self.getMaxDimension().?, "height").*)) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn isValid(self: *Self, frame: ?*Long, bufferedImage: ?*BufferedImage, rectangle: ?*Rectangle) bool {
        _ = frame;
        _ = bufferedImage;
        _ = rectangle;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn setMinDimension(self: *Self, minDimension: ?*Dimension) void {
        self.minDimension = minDimension;
    }
    

    pub fn setMaxDimension(self: *Self, maxDimension: ?*Dimension) void {
        self.maxDimension = maxDimension;
    }
    

    pub fn getMaxMotionRectangles(self: *Self) i32 {
        return self.maxMotionRectangles;
    }
    

    pub fn setMaxMotionRectangles(self: *Self, maxMotionRectangles: i32) void {
        self.maxMotionRectangles = maxMotionRectangles;
    }
    

    pub fn getMinArea(self: *Self) i32 {
        return self.minArea;
    }
    

    pub fn setMinArea(self: *Self, minArea: i32) void {
        self.minArea = minArea;
    }
};

