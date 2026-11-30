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
// package org.allbinary.media.image.comparison.motion

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const BufferedImage = @import("java/awt/image/BufferedImage.zig").BufferedImage;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const MotionRectangleConstraintsInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getMaxMotionRectanglesFn: *const fn (interface_pointer: *anyopaque) i32,
    getMinDimensionFn: *const fn (interface_pointer: *anyopaque) ?*Dimension,
    getMinAreaFn: *const fn (interface_pointer: *anyopaque) i32,
    getMaxDimensionFn: *const fn (interface_pointer: *anyopaque) ?*Dimension,
    isTooSmallFn: *const fn (interface_pointer: *anyopaque, rectangle: ?*Rectangle) bool,
    isAreaTooSmallFn: *const fn (interface_pointer: *anyopaque, rectangle: ?*Rectangle) bool,
    isTooBigFn: *const fn (interface_pointer: *anyopaque, rectangle: ?*Rectangle) bool,
    isValidFn: *const fn (interface_pointer: *anyopaque, frame: ?*Long, bufferedImage: ?*BufferedImage, rectangle: ?*Rectangle) bool,

    pub fn getMaxMotionRectangles(self: *Self) i32 {
        return self.getMaxMotionRectanglesFn(self.pointer);
    }

    pub fn getMinDimension(self: *Self) ?*Dimension {
        return self.getMinDimensionFn(self.pointer);
    }

    pub fn getMinArea(self: *Self) i32 {
        return self.getMinAreaFn(self.pointer);
    }

    pub fn getMaxDimension(self: *Self) ?*Dimension {
        return self.getMaxDimensionFn(self.pointer);
    }

    pub fn isTooSmall(self: *Self, rectangle: ?*Rectangle) bool {
        return self.isTooSmallFn(self.pointer, rectangle);
    }

    pub fn isAreaTooSmall(self: *Self, rectangle: ?*Rectangle) bool {
        return self.isAreaTooSmallFn(self.pointer, rectangle);
    }

    pub fn isTooBig(self: *Self, rectangle: ?*Rectangle) bool {
        return self.isTooBigFn(self.pointer, rectangle);
    }

    pub fn isValid(self: *Self, frame: ?*Long, bufferedImage: ?*BufferedImage, rectangle: ?*Rectangle) bool {
        return self.isValidFn(self.pointer, frame, bufferedImage, rectangle);
    }

    pub fn toString(self: *Self) ?*String {
        return self.toStringFn(self.pointer);
    }

    // The interface value of an object with the methods. Like a Java class a method can be declared by the object or a superclass.
    pub fn of(object: anytype) ?*Self {
        const ImplementationType = @TypeOf(object);
        if (comptime Inheritance.extendsInterface(ImplementationType, Self)) return Inheritance.interfaceBaseOf(Self, object);
        const Methods = struct {
            fn toString(pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(pointer));
                return String.valueOf(implementation);
            }
            fn getMaxMotionRectangles(interface_pointer: *anyopaque) i32 {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "getMaxMotionRectangles").getMaxMotionRectangles();
            }
            fn getMinDimension(interface_pointer: *anyopaque) ?*Dimension {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Dimension, Inheritance.receiver(implementation, "getMinDimension").getMinDimension());
            }
            fn getMinArea(interface_pointer: *anyopaque) i32 {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "getMinArea").getMinArea();
            }
            fn getMaxDimension(interface_pointer: *anyopaque) ?*Dimension {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Dimension, Inheritance.receiver(implementation, "getMaxDimension").getMaxDimension());
            }
            fn isTooSmall(interface_pointer: *anyopaque, rectangle: ?*Rectangle) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "isTooSmall", .{ rectangle });
            }
            fn isAreaTooSmall(interface_pointer: *anyopaque, rectangle: ?*Rectangle) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "isAreaTooSmall", .{ rectangle });
            }
            fn isTooBig(interface_pointer: *anyopaque, rectangle: ?*Rectangle) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "isTooBig", .{ rectangle });
            }
            fn isValid(interface_pointer: *anyopaque, frame: ?*Long, bufferedImage: ?*BufferedImage, rectangle: ?*Rectangle) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "isValid", .{ frame, bufferedImage, rectangle });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .getMaxMotionRectanglesFn = Methods.getMaxMotionRectangles, .getMinDimensionFn = Methods.getMinDimension, .getMinAreaFn = Methods.getMinArea, .getMaxDimensionFn = Methods.getMaxDimension, .isTooSmallFn = Methods.isTooSmall, .isAreaTooSmallFn = Methods.isAreaTooSmall, .isTooBigFn = Methods.isTooBig, .isValidFn = Methods.isValid };
        return this;
    }
};

