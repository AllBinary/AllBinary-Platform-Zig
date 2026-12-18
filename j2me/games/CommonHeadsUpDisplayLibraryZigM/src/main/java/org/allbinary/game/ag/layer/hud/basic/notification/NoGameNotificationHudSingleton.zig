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
// package org.allbinary.game.ag.layer.hud.basic.notification

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicHudFactory = @import("org/allbinary/game/graphics/hud/BasicHudFactory.zig").BasicHudFactory;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const GameNotificationHud = @import("org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHud.zig").GameNotificationHud;
const NoGameGameNotificationHud = @import("org/allbinary/game/ag/layer/hud/basic/notification/NoGameGameNotificationHud.zig").NoGameGameNotificationHud;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const NoGameNotificationHudSingleton = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.layer.hud.basic.notification.NoGameNotificationHudSingleton";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    gameNotificationHud: ?*GameNotificationHud = null,
    var instance: ?*NoGameNotificationHudSingleton = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = NoGameNotificationHudSingleton.create();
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.gameNotificationHud = Inheritance.upcast(?*GameNotificationHud, (jclinit_N65897: { Inheritance.clinit(GameNotificationHud); break :jclinit_N65897 Inheritance.Declaring(GameNotificationHud, "NULL_GAME_NOTIFICATION").NULL_GAME_NOTIFICATION; }));
    }
    

    pub fn getInstance() ?*NoGameNotificationHudSingleton {
        Self.jclinit();
        return Inheritance.upcast(?*NoGameNotificationHudSingleton, Inheritance.upcast(?*NoGameNotificationHudSingleton, NoGameNotificationHudSingleton.instance));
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
        { // try
            const basicHudFactory: ?*BasicHudFactory = Inheritance.upcast(?*BasicHudFactory, BasicHudFactory.getInstance()); _ = basicHudFactory;
            this.gameNotificationHud = Inheritance.upcast(@TypeOf(this.gameNotificationHud), NoGameGameNotificationHud.create());
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").*, e });
    }
    

    pub fn getGameNotificationHud(self: *Self) ?*GameNotificationHud {
        return Inheritance.upcast(?*GameNotificationHud, self.gameNotificationHud);
    }
};

