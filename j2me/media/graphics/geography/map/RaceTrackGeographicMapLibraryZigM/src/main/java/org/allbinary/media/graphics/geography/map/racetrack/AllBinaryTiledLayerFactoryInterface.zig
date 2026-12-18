// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const RaceTrackData = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.zig").RaceTrackData;
const RaceTrackInfo = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.zig").RaceTrackInfo;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const AllBinaryTiledLayerFactoryInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getInstanceFn: *const fn (interface_pointer: *anyopaque, raceTrackInfo: ?*RaceTrackInfo, raceTrackData: ?*RaceTrackData) ?*AllBinaryTiledLayer,
    getMiniInstanceFn: *const fn (interface_pointer: *anyopaque, raceTrackData: ?*RaceTrackData) ?*AllBinaryTiledLayer,

    pub fn getInstance(self: *Self, raceTrackInfo: ?*RaceTrackInfo, raceTrackData: ?*RaceTrackData) ?*AllBinaryTiledLayer {
        return self.getInstanceFn(self.pointer, raceTrackInfo, raceTrackData);
    }

    pub fn getMiniInstance(self: *Self, raceTrackData: ?*RaceTrackData) ?*AllBinaryTiledLayer {
        return self.getMiniInstanceFn(self.pointer, raceTrackData);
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
            fn getInstance(interface_pointer: *anyopaque, raceTrackInfo: ?*RaceTrackInfo, raceTrackData: ?*RaceTrackData) ?*AllBinaryTiledLayer {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(implementation, "getInstance", .{ raceTrackInfo, raceTrackData }));
            }
            fn getMiniInstance(interface_pointer: *anyopaque, raceTrackData: ?*RaceTrackData) ?*AllBinaryTiledLayer {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.call(implementation, "getMiniInstance", .{ raceTrackData }));
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Inheritance.thisObject(object).?, .toStringFn = Methods.toString, .getInstanceFn = Methods.getInstance, .getMiniInstanceFn = Methods.getMiniInstance };
        return this;
    }
};

