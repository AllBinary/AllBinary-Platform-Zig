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
// package org.allbinary.game.score

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const HighScoreCommands = @import("org/allbinary/game/score/HighScoreCommands.zig").HighScoreCommands;
const HighScoreCommandsBaseFactory = @import("org/allbinary/game/score/HighScoreCommandsBaseFactory.zig").HighScoreCommandsBaseFactory;

pub const HighScoreCommandsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.score.HighScoreCommandsFactory";
    base: HighScoreCommandsBaseFactory = undefined,
    var instance: ?*HighScoreCommandsFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = HighScoreCommandsFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(HighScoreCommandsBaseFactory);
        staticInit();
    }
    

    pub fn getInstance() ?*HighScoreCommandsFactory {
        Self.jclinit();
        return Inheritance.upcast(?*HighScoreCommandsFactory, Inheritance.upcast(?*HighScoreCommandsFactory, HighScoreCommandsFactory.instance));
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
        Inheritance.construct(&this.base, "create1", .{ (allocator.dupe(?*Command, &[_]?*Command{ Inheritance.upcast(?*Command, Inheritance.fieldPointer(HighScoreCommands.getInstance().?, "PERSONAL").*), Inheritance.upcast(?*Command, Inheritance.fieldPointer(HighScoreCommands.getInstance().?, "WORLD").*) }) catch unreachable) });
        Inheritance.bindOverrides(this);
    }
};

