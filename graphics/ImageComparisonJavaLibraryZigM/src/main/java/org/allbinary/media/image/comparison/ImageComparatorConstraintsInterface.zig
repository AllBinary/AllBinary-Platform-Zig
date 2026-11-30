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
// package org.allbinary.media.image.comparison

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const BufferedImage = @import("java/awt/image/BufferedImage.zig").BufferedImage;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const ImageComparatorConstraintsInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getMaxNonMatchingPixelDeltasFn: *const fn (interface_pointer: *anyopaque) i32,
    isCollisionWithAvoidRectangles__RectangleFn: *const fn (interface_pointer: *anyopaque, rectangle: ?*Rectangle) bool,
    isCollisionWithAvoidRectangles__GPointFn: *const fn (interface_pointer: *anyopaque, point: ?*GPoint) bool,
    isColorAllowedFn: *const fn (interface_pointer: *anyopaque, frame: i32, point: ?*GPoint, color: ?*Color) bool,
    isImageValidFn: *const fn (interface_pointer: *anyopaque, bufferedImage: ?*BufferedImage) bool,
    isFrameAllowedFn: *const fn (interface_pointer: *anyopaque, frame: i32) bool,

    pub fn getMaxNonMatchingPixelDeltas(self: *Self) i32 {
        return self.getMaxNonMatchingPixelDeltasFn(self.pointer);
    }

    pub fn isCollisionWithAvoidRectangles__Rectangle(self: *Self, rectangle: ?*Rectangle) bool {
        return self.isCollisionWithAvoidRectangles__RectangleFn(self.pointer, rectangle);
    }

    pub fn isCollisionWithAvoidRectangles__GPoint(self: *Self, point: ?*GPoint) bool {
        return self.isCollisionWithAvoidRectangles__GPointFn(self.pointer, point);
    }

    pub fn isColorAllowed(self: *Self, frame: i32, point: ?*GPoint, color: ?*Color) bool {
        return self.isColorAllowedFn(self.pointer, frame, point, color);
    }

    pub fn isImageValid(self: *Self, bufferedImage: ?*BufferedImage) bool {
        return self.isImageValidFn(self.pointer, bufferedImage);
    }

    pub fn isFrameAllowed(self: *Self, frame: i32) bool {
        return self.isFrameAllowedFn(self.pointer, frame);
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
            fn getMaxNonMatchingPixelDeltas(interface_pointer: *anyopaque) i32 {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "getMaxNonMatchingPixelDeltas").getMaxNonMatchingPixelDeltas();
            }
            fn isCollisionWithAvoidRectangles__Rectangle(interface_pointer: *anyopaque, rectangle: ?*Rectangle) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "isCollisionWithAvoidRectangles", .{ rectangle });
            }
            fn isCollisionWithAvoidRectangles__GPoint(interface_pointer: *anyopaque, point: ?*GPoint) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "isCollisionWithAvoidRectangles", .{ point });
            }
            fn isColorAllowed(interface_pointer: *anyopaque, frame: i32, point: ?*GPoint, color: ?*Color) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "isColorAllowed", .{ frame, point, color });
            }
            fn isImageValid(interface_pointer: *anyopaque, bufferedImage: ?*BufferedImage) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "isImageValid", .{ bufferedImage });
            }
            fn isFrameAllowed(interface_pointer: *anyopaque, frame: i32) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "isFrameAllowed", .{ frame });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .getMaxNonMatchingPixelDeltasFn = Methods.getMaxNonMatchingPixelDeltas, .isCollisionWithAvoidRectangles__RectangleFn = Methods.isCollisionWithAvoidRectangles__Rectangle, .isCollisionWithAvoidRectangles__GPointFn = Methods.isCollisionWithAvoidRectangles__GPoint, .isColorAllowedFn = Methods.isColorAllowed, .isImageValidFn = Methods.isImageValid, .isFrameAllowedFn = Methods.isFrameAllowed };
        return this;
    }
};

