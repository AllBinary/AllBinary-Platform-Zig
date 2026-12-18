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
// package org.allbinary.game.configuration

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Item = @import("javax/microedition/lcdui/Item.zig").Item;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const GameConfiguration = @import("org/allbinary/game/configuration/GameConfiguration.zig").GameConfiguration;
const GameConfigurationCentral = @import("org/allbinary/game/configuration/GameConfigurationCentral.zig").GameConfigurationCentral;
const GameConfigurationGauge = @import("org/allbinary/game/configuration/GameConfigurationGauge.zig").GameConfigurationGauge;
const GameConfigurationSingleton = @import("org/allbinary/game/configuration/GameConfigurationSingleton.zig").GameConfigurationSingleton;
const GameOptionsForm = @import("org/allbinary/game/configuration/GameOptionsForm.zig").GameOptionsForm;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GameConfigurationUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.GameConfigurationUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    GAUGE_UPDATE: ?*String = null,
    FROM: ?*String = null,
    TO: ?*String = null,
    COMPETITION_VALUE: i32 = 0,
    var instance: ?*GameConfigurationUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GameConfigurationUtil.create();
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
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.GAUGE_UPDATE = String.literal("Gauge Update: ");
        this.FROM = String.literal(" from: ");
        this.TO = String.literal(" to: ");
        this.COMPETITION_VALUE = 1;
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
    }
    

    pub fn getInstance() ?*GameConfigurationUtil {
        Self.jclinit();
        return Inheritance.upcast(?*GameConfigurationUtil, Inheritance.upcast(?*GameConfigurationUtil, GameConfigurationUtil.instance));
    }
    

    // throws Exception
    pub fn change(self: *Self, gameOptionsForm: ?*GameOptionsForm, gauge: ?*GameConfigurationGauge) void {
        _ = Inheritance.call(self, "update", .{ gauge });
        const gameConfigurationSingleton: ?*GameConfigurationSingleton = Inheritance.upcast(?*GameConfigurationSingleton, GameConfigurationSingleton.getInstance());
        const gameConfiguration: ?*GameConfiguration = Inheritance.upcast(?*GameConfiguration, Inheritance.call(gameConfigurationSingleton.?, "getInstanceByName", .{ Inheritance.call(gauge.?, "getLabel", .{  }) }));
        _ = Inheritance.call(self, "updateChallange", .{ gameOptionsForm, gameConfiguration });
    }
    

    // throws Exception
    pub fn update(self: *Self, gauge: ?*GameConfigurationGauge) void {
        const gameConfigurationSingleton: ?*GameConfigurationSingleton = Inheritance.upcast(?*GameConfigurationSingleton, GameConfigurationSingleton.getInstance());
        const gameConfiguration: ?*GameConfiguration = Inheritance.upcast(?*GameConfiguration, Inheritance.call(gameConfigurationSingleton.?, "getInstanceByName", .{ Inheritance.call(gauge.?, "getLabel", .{  }) }));
        const smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        const value: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.call(smallIntegerSingletonFactory.?, "getAt", .{ Inheritance.plus(Inheritance.call(gauge.?, "getValue", .{  }), Inheritance.call(Inheritance.call(gameConfiguration.?, "getMinValue", .{  }).?, "intValue", .{  })) }));
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.GAUGE_UPDATE });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(gameConfiguration.?, "getName", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.FROM });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.call(Inheritance.call(gameConfiguration.?, "getValue", .{  }).?, "intValue", .{  })) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.TO });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.call(value.?, "intValue", .{  })) });
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(self.commonStrings.?, "UPDATE").* });
        _ = Inheritance.call(gameConfiguration.?, "setValue", .{ value });
    }
    

    // throws Exception
    pub fn setDefault(self: *Self, gauge: ?*GameConfigurationGauge) void {
        const gameConfigurationSingleton: ?*GameConfigurationSingleton = Inheritance.upcast(?*GameConfigurationSingleton, GameConfigurationSingleton.getInstance());
        const gameConfiguration: ?*GameConfiguration = Inheritance.upcast(?*GameConfiguration, Inheritance.call(gameConfigurationSingleton.?, "getInstanceByName", .{ Inheritance.call(gauge.?, "getLabel", .{  }) }));
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Gauge Default: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(gameConfiguration.?, "getName", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.TO });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.call(Inheritance.call(gameConfiguration.?, "getDefaultValue", .{  }).?, "intValue", .{  })) });
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, String.literal("setDefault") });
        _ = Inheritance.call(gauge.?, "setValue", .{ Inheritance.arithmetic(.subtract, Inheritance.call(Inheritance.call(gameConfiguration.?, "getDefaultValue", .{  }).?, "intValue", .{  }), Inheritance.call(Inheritance.call(gameConfiguration.?, "getMinValue", .{  }).?, "intValue", .{  })) });
        _ = Inheritance.call(gameConfiguration.?, "setValue", .{ Inheritance.call(gameConfiguration.?, "getDefaultValue", .{  }) });
    }
    

    // throws Exception
    pub fn updateChallange(self: *Self, gameOptionsForm: ?*GameOptionsForm, gameConfiguration: ?*GameConfiguration) void {
        const gameConfigurationSingleton: ?*GameConfigurationSingleton = Inheritance.upcast(?*GameConfigurationSingleton, GameConfigurationSingleton.getInstance());
        const gameConfigurationCentral: ?*GameConfigurationCentral = Inheritance.upcast(?*GameConfigurationCentral, GameConfigurationCentral.getInstance());
        if (Object.same(gameConfiguration, Inheritance.fieldPointer(gameConfigurationCentral.?, "CHALLENGE_LEVEL").*)) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("updateChallange") });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "COLLIDE_DAMAGE").*.?, "setValue", .{ Inheritance.call(gameConfiguration.?, "getValue", .{  }) });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "ATTACK_CHALLENGE_LEVEL").*.?, "setValue", .{ Inheritance.call(gameConfiguration.?, "getValue", .{  }) });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "DURABILITY_CHALLENGE_LEVEL").*.?, "setValue", .{ Inheritance.call(gameConfiguration.?, "getValue", .{  }) });
            _ = Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "SPEED_CHALLENGE_LEVEL").*.?, "setValue", .{ Inheritance.call(gameConfiguration.?, "getValue", .{  }) });
            const size: i32 = Inheritance.call(gameOptionsForm.?, "size", .{  });
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const item: ?*Item = Inheritance.upcast(?*Item, Inheritance.call(gameOptionsForm.?, "get", .{ index }));
                if (Object.instanceOf(Object.of(item), GameConfigurationGauge)) {
                    const gauge: ?*GameConfigurationGauge = Inheritance.upcast(?*GameConfigurationGauge, Inheritance.cast(?*GameConfigurationGauge, item));
                    const name: ?*String = Inheritance.upcast(?*String, Inheritance.call(item.?, "getLabel", .{  }));
                    const nextGameConfiguration: ?*GameConfiguration = Inheritance.upcast(?*GameConfiguration, Inheritance.call(gameConfigurationSingleton.?, "getInstanceByName", .{ name }));
                    if (Object.same(nextGameConfiguration, Inheritance.fieldPointer(gameConfigurationCentral.?, "COLLIDE_DAMAGE").*)) {
                        _ = Inheritance.call(gauge.?, "setValue", .{ Inheritance.arithmetic(.subtract, Inheritance.call(Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "COLLIDE_DAMAGE").*.?, "getValue", .{  }).?, "intValue", .{  }), Inheritance.call(Inheritance.call(gameConfiguration.?, "getMinValue", .{  }).?, "intValue", .{  })) });
                    } else if (Object.same(nextGameConfiguration, Inheritance.fieldPointer(gameConfigurationCentral.?, "DURABILITY_CHALLENGE_LEVEL").*)) {
                        _ = Inheritance.call(gauge.?, "setValue", .{ Inheritance.arithmetic(.subtract, Inheritance.call(Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "DURABILITY_CHALLENGE_LEVEL").*.?, "getValue", .{  }).?, "intValue", .{  }), Inheritance.call(Inheritance.call(gameConfiguration.?, "getMinValue", .{  }).?, "intValue", .{  })) });
                    } else if (Object.same(nextGameConfiguration, Inheritance.fieldPointer(gameConfigurationCentral.?, "ATTACK_CHALLENGE_LEVEL").*)) {
                        _ = Inheritance.call(gauge.?, "setValue", .{ Inheritance.arithmetic(.subtract, Inheritance.call(Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "ATTACK_CHALLENGE_LEVEL").*.?, "getValue", .{  }).?, "intValue", .{  }), Inheritance.call(Inheritance.call(gameConfiguration.?, "getMinValue", .{  }).?, "intValue", .{  })) });
                    } else if (Object.same(nextGameConfiguration, Inheritance.fieldPointer(gameConfigurationCentral.?, "SPEED_CHALLENGE_LEVEL").*)) {
                        _ = Inheritance.call(gauge.?, "setValue", .{ Inheritance.arithmetic(.subtract, Inheritance.call(Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "SPEED_CHALLENGE_LEVEL").*.?, "getValue", .{  }).?, "intValue", .{  }), Inheritance.call(Inheritance.call(gameConfiguration.?, "getMinValue", .{  }).?, "intValue", .{  })) });
                    }
                }
                }
            }
        }
    }
    

    pub fn updateCompetitionValue(self: *Self) void {
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("updateCompetitionValue") });
        const gameConfigurationCentral: ?*GameConfigurationCentral = Inheritance.upcast(?*GameConfigurationCentral, GameConfigurationCentral.getInstance());
        self.COMPETITION_VALUE = Inheritance.plus(Inheritance.plus(Inheritance.plus(Inheritance.call(Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "COLLIDE_DAMAGE").*.?, "getValue", .{  }).?, "intValue", .{  }), Inheritance.call(Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "ATTACK_CHALLENGE_LEVEL").*.?, "getValue", .{  }).?, "intValue", .{  })), Inheritance.call(Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "DURABILITY_CHALLENGE_LEVEL").*.?, "getValue", .{  }).?, "intValue", .{  })), Inheritance.call(Inheritance.call(Inheritance.fieldPointer(gameConfigurationCentral.?, "SPEED_CHALLENGE_LEVEL").*.?, "getValue", .{  }).?, "intValue", .{  }));
        self.COMPETITION_VALUE = (self.COMPETITION_VALUE >> @intCast(2));
    }
    

    pub fn getCompetitionValue(self: *Self) i32 {
        return self.COMPETITION_VALUE;
    }
};

