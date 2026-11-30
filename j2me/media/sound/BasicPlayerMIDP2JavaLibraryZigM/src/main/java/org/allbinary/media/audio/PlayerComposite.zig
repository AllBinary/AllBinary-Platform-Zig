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
// package org.allbinary.media.audio

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Control = @import("javax/microedition/media/Control.zig").Control;
const Controllable = @import("javax/microedition/media/Controllable.zig").Controllable;
const MediaException = @import("javax/microedition/media/MediaException.zig").MediaException;
const Player = @import("javax/microedition/media/Player.zig").Player;
const PlayerListener = @import("javax/microedition/media/PlayerListener.zig").PlayerListener;
const TimeBase = @import("javax/microedition/media/TimeBase.zig").TimeBase;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const Controllable2 = @import("org/allbinary/media/audio/Controllable2.zig").Controllable2;
const TimeBaseInterface = @import("org/allbinary/media/audio/TimeBaseInterface.zig").TimeBaseInterface;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

//BasicPlayerMIDP2
pub const PlayerComposite = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.audio.PlayerComposite";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    player: ?*Player = null,
    timeElapsedHelper: ?*TimeDelayHelper = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    // Implements Controllable
    // Implements Player

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        this.timeElapsedHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 0 });
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
    }
    

    pub fn create2(player: ?*Player, repeatTime: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(player, repeatTime);
        return this;
    }

    pub fn jinit2(this: *Self, player: ?*Player, repeatTime: i32) void {
        _ = &this;
        this.initFields();
        this.player = player;
        Inheritance.fieldPointer(this.timeElapsedHelper.?, "delay").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.timeElapsedHelper.?, "delay").*), repeatTime);
    }
    

    pub fn addPlayerListener(self: *Self, playerListener: ?*PlayerListener) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.call(self.player.?, "addPlayerListener", .{ playerListener });
    }
    

    pub fn removePlayerListener(self: *Self, playerListener: ?*PlayerListener) void {
        _ = Inheritance.call(self.player.?, "removePlayerListener", .{ playerListener });
    }
    

    pub fn close(self: *Self) void {
        _ = Inheritance.receiver(self.player.?, "close").close();
    }
    

    pub fn deallocate(self: *Self) void {
        _ = Inheritance.receiver(self.player.?, "deallocate").deallocate();
    }
    

    pub fn getContentType(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(self.player.?, "getContentType").getContentType());
    }
    

    pub fn getDuration(self: *Self) i64 {
        return Inheritance.receiver(self.player.?, "getDuration").getDuration();
    }
    

    pub fn getMediaTime(self: *Self) i64 {
        return Inheritance.receiver(self.player.?, "getMediaTime").getMediaTime();
    }
    

    pub fn getTimeBase(self: *Self) ?*TimeBase {
        return Inheritance.upcast(?*TimeBase, Inheritance.receiverOf((Inheritance.cast(?*TimeBaseInterface, self.player)).?, "getTimeBase").getTimeBase());
    }
    

    // throws MediaException
    pub fn setTimeBase(self: *Self, timeBase: ?*TimeBase) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.call((Inheritance.cast(?*TimeBaseInterface, self.player)).?, "setTimeBase", .{ timeBase });
    }
    

    pub fn prefetch(self: *Self) void {
        { // try
            _ = Inheritance.receiver(self.player.?, "prefetch").prefetch();
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("prefetch"), e });
    }
    

    pub fn realize(self: *Self) void {
        { // try
            _ = Inheritance.receiver(self.player.?, "realize").realize();
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("realize"), e });
    }
    

    pub fn getState(self: *Self) i32 {
        return Inheritance.receiver(self.player.?, "getState").getState();
    }
    

    pub fn setLoopCount(self: *Self, count: i32) void {
        _ = Inheritance.call(self.player.?, "setLoopCount", .{ count });
    }
    

    pub fn setMediaTime(self: *Self, now: i64) i64 {
        { // try
            return Inheritance.call(self.player.?, "setMediaTime", .{ now });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("setMediaTime"), e });
//             return Inheritance.number(i64, -1);
    }
    

    pub fn start(self: *Self) void {
        { // try
            if (Inheritance.call(self.timeElapsedHelper.?, "isTime", .{ Inheritance.fieldPointer(self.gameTickTimeDelayHelper.?, "startTime").* })) {
                _ = Inheritance.receiver(self.player.?, "start").start();
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "START_METHOD_NAME").*, e });
    }
    

    pub fn stop(self: *Self) void {
        { // try
            _ = Inheritance.receiver(self.player.?, "stop").stop();
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("stop"), e });
    }
    

    pub fn getControl(self: *Self, controlType: ?*String) ?*Control {
        return Inheritance.upcast(?*Control, Inheritance.call(self.player.?, "getControl", .{ controlType }));
    }
    

    pub fn getControls(self: *Self) []?*Control {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn setVolume(self: *Self, leftVolume: i32, rightVolume: i32) void {
        const controllable2: ?*Controllable2 = Inheritance.upcast(?*Controllable2, (Inheritance.cast(?*Controllable2, self.player)));
        _ = Inheritance.call(controllable2.?, "setVolume", .{ leftVolume, rightVolume });
    }
    

    pub fn getPlayerP(self: *Self) ?*Player {
        return Inheritance.upcast(?*Player, self.player);
    }
};

