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
// package org.allbinary

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameCommandsFactory = @import("org/allbinary/game/commands/GameCommandsFactory.zig").GameCommandsFactory;
const MultiPlayerGameFeatureFactory = @import("org/allbinary/game/configuration/feature/MultiPlayerGameFeatureFactory.zig").MultiPlayerGameFeatureFactory;
const MyCanvas = @import("org/allbinary/graphics/displayable/MyCanvas.zig").MyCanvas;
const GenericOperatingSystem = @import("org/allbinary/logic/system/os/GenericOperatingSystem.zig").GenericOperatingSystem;
const OperatingSystemFactory = @import("org/allbinary/logic/system/os/OperatingSystemFactory.zig").OperatingSystemFactory;

pub const PostGameCommandFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.PostGameCommandFactory";
    var instance: ?*PostGameCommandFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = PostGameCommandFactory.create();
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
    

    pub fn getInstance() ?*PostGameCommandFactory {
        Self.jclinit();
        return Inheritance.upcast(?*PostGameCommandFactory, Inheritance.upcast(?*PostGameCommandFactory, PostGameCommandFactory.instance));
    }
    

    pub fn addCommands(self: *Self, canvas: ?*MyCanvas) void {
        _ = &self;
        const operatingSystemInterface: ?*GenericOperatingSystem = Inheritance.upcast(?*GenericOperatingSystem, Inheritance.receiverOf(OperatingSystemFactory.getInstance().?, "getOperatingSystemInstance").getOperatingSystemInstance());
        const gameCommandsFactory: ?*GameCommandsFactory = Inheritance.upcast(?*GameCommandsFactory, GameCommandsFactory.getInstance());
        if (!operatingSystemInterface.?.isOverScan()) {
            _ = Inheritance.call(canvas.?, "addCommand", .{ Inheritance.fieldPointer(gameCommandsFactory.?, "TOGGLE_KEYBOARD").* });
        }
        _ = Inheritance.call(MultiPlayerGameFeatureFactory.getInstance().?, "addCommands", .{ canvas });
    }
};

