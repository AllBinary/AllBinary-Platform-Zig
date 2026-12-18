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
// package org.allbinary.game.ag.life

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LifeInterface = @import("org/allbinary/game/ag/life/LifeInterface.zig").LifeInterface;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const Life = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.life.Life";
    pub const java_virtual = true;
    pub const java_interfaces = .{ LifeInterface };
    jdynamic: ?Object = null,
    lives: i16 = 0,
    startLives: i16 = 0,
    maxlives: i16 = 0,
    // Implements LifeInterface
    pub var NO_LIFE: ?*Life = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NO_LIFE = Inheritance.upcast(?*Life, Life.createLife());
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
        _ = this;
        
        
        
    }
    

    pub fn createLife() ?*Life {
        Self.jclinit();
        { // try
            return Inheritance.callStatic(Life, "create2", .{ Inheritance.number(i16, 0), Inheritance.number(i16, 0) });
        }
        // catch (Exception e):
//             std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn create2(lives: i16, maxlives: i16) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(lives, maxlives);
        return this;
    }

    pub fn jinit2(this: *Self, lives: i16, maxlives: i16) void {
        _ = &this;
        this.initFields();
        this.maxlives = maxlives;
        if (lives > this.maxlives) {
            std.debug.panic("java.lang.Exception: {s}", .{String.text(String.literal("To Many Lives"))});
        }
        this.lives = lives;
        this.startLives = lives;
    }
    

    pub fn get(self: *Self) i16 {
        return self.lives;
    }
    

    pub fn set(self: *Self, lives: i16) void {
        self.lives = lives;
    }
    

    pub fn reset(self: *Self) void {
        self.lives = self.startLives;
    }
    

    pub fn add(self: *Self, lives: i16) void {
        if (!Inheritance.call(self, "reachedLimit", .{  })) {
            if (self.lives + lives <= Inheritance.number(i32, Inheritance.call(self, "getMaxlives", .{  }))) {
                self.lives = Inheritance.number(i16, (self.lives + lives));
            } else {
                self.lives = Inheritance.call(self, "getMaxlives", .{  });
            }
        }
    }
    

    pub fn isAlive(self: *Self) bool {
        if (Inheritance.number(i32, self.lives) <= 0) {
            return false;
        } else {
            return true;
        }
    }
    

    pub fn getMaxlives(self: *Self) i16 {
        return self.maxlives;
    }
    

    pub fn reachedLimit(self: *Self) bool {
        if (self.lives > self.maxlives or Inheritance.number(i32, self.lives) < 0) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn deaths(self: *Self, lives: i16) void {
        if (!Inheritance.call(self, "reachedLimit", .{  })) {
            if (self.lives - lives >= 0) {
                self.lives = Inheritance.number(i16, (self.lives - lives));
            } else {
                self.lives = 0;
            }
        }
    }
    

    pub fn getStartLives(self: *Self) i16 {
        return self.startLives;
    }
    

    pub fn setStartLives(self: *Self, startLives: i16) void {
        self.startLives = startLives;
    }
};

