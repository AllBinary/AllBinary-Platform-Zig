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
// package org.allbinary.game.score.remote

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HighScore = @import("org/allbinary/game/score/HighScore.zig").HighScore;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const RemoteHighScores = @import("org/allbinary/game/score/remote/RemoteHighScores.zig").RemoteHighScores;

// Java interface: an implementation is a pointer and a table of functions
pub const RemoteHighScoresSubmissionProcessorInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    processFn: *const fn (interface_pointer: *anyopaque, remoteHighScores: ?*RemoteHighScores, abeClientInformation: ?*AbeClientInformationInterface, highScore: ?*HighScore) void,

    pub fn process(self: *Self, remoteHighScores: ?*RemoteHighScores, abeClientInformation: ?*AbeClientInformationInterface, highScore: ?*HighScore) void {
        return self.processFn(self.pointer, remoteHighScores, abeClientInformation, highScore);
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
            fn process(interface_pointer: *anyopaque, remoteHighScores: ?*RemoteHighScores, abeClientInformation: ?*AbeClientInformationInterface, highScore: ?*HighScore) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "process", .{ remoteHighScores, abeClientInformation, highScore });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .processFn = Methods.process };
        return this;
    }
};

