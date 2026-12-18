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
// package org.allbinary.game.init

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
const FeaturedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.zig").FeaturedAnimationInterfaceFactoryInterfaceFactory;
const GameConfigurationCentral = @import("org/allbinary/game/configuration/GameConfigurationCentral.zig").GameConfigurationCentral;
const ChangedGameFeatureListener = @import("org/allbinary/game/configuration/event/ChangedGameFeatureListener.zig").ChangedGameFeatureListener;
const InputFeatureFactory = @import("org/allbinary/game/configuration/feature/InputFeatureFactory.zig").InputFeatureFactory;
const MainFeatureFactory = @import("org/allbinary/game/configuration/feature/MainFeatureFactory.zig").MainFeatureFactory;
const PlatformInputMappingFactory = @import("org/allbinary/game/input/PlatformInputMappingFactory.zig").PlatformInputMappingFactory;
const GameKeyEventFactory = @import("org/allbinary/game/input/event/GameKeyEventFactory.zig").GameKeyEventFactory;
const FeaturedResourceRelativeRelationshipFactory = @import("org/allbinary/game/resource/FeaturedResourceRelativeRelationshipFactory.zig").FeaturedResourceRelativeRelationshipFactory;
const ResourceInitialization = @import("org/allbinary/game/resource/ResourceInitialization.zig").ResourceInitialization;
const ResourceLoadingLevelFactory = @import("org/allbinary/game/resource/ResourceLoadingLevelFactory.zig").ResourceLoadingLevelFactory;
const ProgressCanvas = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.zig").ProgressCanvas;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
const GameFeatureImageCacheFactory = @import("org/allbinary/image/GameFeatureImageCacheFactory.zig").GameFeatureImageCacheFactory;
const CompleteMotionGestureInputToGameMotionGestureInput = @import("org/allbinary/input/motion/CompleteMotionGestureInputToGameMotionGestureInput.zig").CompleteMotionGestureInputToGameMotionGestureInput;
const BasicTouchInputFactory = @import("org/allbinary/input/motion/button/BasicTouchInputFactory.zig").BasicTouchInputFactory;
const CancelTouchButtonInputFactory = @import("org/allbinary/input/motion/button/CancelTouchButtonInputFactory.zig").CancelTouchButtonInputFactory;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const GameInitializationInterface = @import("org/allbinary/game/init/GameInitializationInterface.zig").GameInitializationInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BaseGameInitialization = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.BaseGameInitialization";
    pub const java_virtual = true;
    pub const java_interfaces = .{ GameInitializationInterface };
    jdynamic: ?Object = null,
    resourceInitializationArray: []?*ResourceInitialization = &.{},
    portion: i32 = 0,
    initialized: bool = false,
    EARLY_RESOURCES: i32 = 0,
    GAME_RESOURCES: i32 = 0,
    EARLY_CHANGABLE_RESOURCES: i32 = 0,
    GAME_CHANGABLE_RESOURCES: i32 = 0,
    gameInitialized: bool = false,
    allLoaded: bool = false,
    // Implements GameInitializationInterface
    pub var NULL_BASE_GAME_INITIALIZATION: ?*BaseGameInitialization = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_BASE_GAME_INITIALIZATION = Inheritance.callStatic(BaseGameInitialization, "create2", .{ array_N66215: { const array_N66215_array = Inheritance.allocateArray(?*ResourceInitialization, @intCast(0)) catch unreachable; @memset(array_N66215_array, null); break :array_N66215 array_N66215_array; }, 0 });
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
        
        
        this.initialized = false;
        this.EARLY_RESOURCES = 0;
        this.GAME_RESOURCES = 1;
        this.EARLY_CHANGABLE_RESOURCES = 2;
        this.GAME_CHANGABLE_RESOURCES = 3;
        this.gameInitialized = false;
        this.allLoaded = false;
    }
    

    pub fn create2(resourceInitializationArray: []?*ResourceInitialization, portion: i32) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(resourceInitializationArray, portion);
        return this;
    }

    pub fn jinit2(this: *Self, resourceInitializationArray: []?*ResourceInitialization, portion: i32) void {
        _ = &this;
        this.initFields();
        this.resourceInitializationArray = resourceInitializationArray;
        this.portion = portion;
    }
    

    // throws Exception
    pub fn initKey(self: *Self, portion: i32) void {
        _ = portion;
        _ = &self;
    }
    

    // throws Exception
    pub fn initKeyMapping(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, portion: i32) void {
        _ = portion;
        _ = &self;
        if (Inheritance.call(ChangedGameFeatureListener.getInstance().?, "isChangedFeature", .{ Inheritance.fieldPointer(InputFeatureFactory.getInstance().?, "INPUT_MAPPING").* })) {
            _ = Inheritance.call(Inheritance.call(PlatformInputMappingFactory.getInstance().?, "getPersistentInputMappingInstance", .{  }).?, "init", .{ abeClientInformation });
            _ = Inheritance.call(ProgressCanvasFactory.getInstance().?, "addNormalPortion", .{ 50, String.literal("Game Keys") });
            _ = Inheritance.call(ChangedGameFeatureListener.getInstance().?, "remove", .{ Inheritance.fieldPointer(InputFeatureFactory.getInstance().?, "INPUT_MAPPING").* });
        }
    }
    

    // throws Exception
    pub fn init(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener, level: i32) void {
        _ = commandListener;
        const resourceLoadingLevelFactory: ?*ResourceLoadingLevelFactory = Inheritance.upcast(?*ResourceLoadingLevelFactory, ResourceLoadingLevelFactory.getInstance());
        if (!Inheritance.call(self, "isInitialized", .{  }) and (level == Inheritance.call(Inheritance.fieldPointer(resourceLoadingLevelFactory.?, "LOAD_ALL").*.?, "getLevel", .{  }) or level == Inheritance.call(Inheritance.fieldPointer(resourceLoadingLevelFactory.?, "LOAD_EARLY").*.?, "getLevel", .{  }))) {
            var localPortion: i32 = 40;
            if (level == Inheritance.call(Inheritance.fieldPointer(resourceLoadingLevelFactory.?, "LOAD_EARLY").*.?, "getLevel", .{  })) {
                localPortion = 8;
            }
            _ = Inheritance.call(self, "setInitialized", .{ true });
            _ = Inheritance.call(self, "initKey", .{ Inheritance.call(self, "getPortion", .{  }) });
            _ = Inheritance.call(self, "initKeyMapping", .{ abeClientInformation, Inheritance.call(self, "getPortion", .{  }) });
            _ = Inheritance.call(GameKeyEventFactory.getInstance().?, "init", .{  });
            const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, ProgressCanvasFactory.getInstance());
            _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ localPortion, String.literal("Game Key Events") });
            _ = Inheritance.call(BasicTouchInputFactory.getInstance().?, "init", .{ Inheritance.call(Inheritance.call(PlatformInputMappingFactory.getInstance().?, "getPersistentInputMappingInstance", .{  }).?, "getInputMapping", .{  }) });
            _ = CancelTouchButtonInputFactory.getInstance();
            _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ localPortion, String.literal("Touch Input") });
            _ = Inheritance.call(CompleteMotionGestureInputToGameMotionGestureInput.getInstance().?, "init", .{  });
            _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ localPortion, String.literal("Motion Input") });
            _ = GameFeatureImageCacheFactory.init();
            _ = Inheritance.call(progressCanvas.?, "addNormalPortion", .{ localPortion, String.literal("Image Cache") });
            _ = Inheritance.call(self.resourceInitializationArray[@intCast(self.EARLY_RESOURCES)].?, "init", .{  });
        }
    }
    

    // throws Exception
    pub fn resourceInitialization(self: *Self, level: i32) void {
        const resourceLoadingLevelFactory: ?*ResourceLoadingLevelFactory = Inheritance.upcast(?*ResourceLoadingLevelFactory, ResourceLoadingLevelFactory.getInstance());
        if (Inheritance.call(self, "resourceAnimationChange", .{  }) and level == Inheritance.call(Inheritance.fieldPointer(resourceLoadingLevelFactory.?, "LOAD_EARLY").*.?, "getLevel", .{  })) {
            _ = Inheritance.call(self, "clearResources", .{  });
            _ = Inheritance.call(self.resourceInitializationArray[@intCast(self.EARLY_CHANGABLE_RESOURCES)].?, "init", .{  });
        }
        if (Inheritance.call(self, "resourceAnimationChange", .{  }) and level == Inheritance.call(Inheritance.fieldPointer(resourceLoadingLevelFactory.?, "LOAD_ALL").*.?, "getLevel", .{  })) {
            if (self.allLoaded) {
                _ = Inheritance.call(self, "clearResources", .{  });
            }
            if (Inheritance.call(Inheritance.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().?, "getList", .{  }).?, "size", .{  }) == 0) {
                _ = Inheritance.call(self.resourceInitializationArray[@intCast(self.EARLY_CHANGABLE_RESOURCES)].?, "init", .{  });
            }
            _ = Inheritance.call(self.resourceInitializationArray[@intCast(self.GAME_CHANGABLE_RESOURCES)].?, "init", .{  });
            self.allLoaded = true;
        }
    }
    

    pub fn resourceAnimationChange(self: *Self) bool {
        _ = &self;
        const changedGameFeatureListener: ?*ChangedGameFeatureListener = Inheritance.upcast(?*ChangedGameFeatureListener, ChangedGameFeatureListener.getInstance());
        const gameConfigurationCentral: ?*GameConfigurationCentral = Inheritance.upcast(?*GameConfigurationCentral, GameConfigurationCentral.getInstance());
        if (Inheritance.call(changedGameFeatureListener.?, "isChangedGameConfiguration", .{ Inheritance.fieldPointer(gameConfigurationCentral.?, "SCALE").* })) {
            return true;
        }
        if (Inheritance.call(ChangedGameFeatureListener.getInstance().?, "isChangedFeature", .{ Inheritance.fieldPointer(MainFeatureFactory.getInstance().?, "STATIC").* })) {
            return true;
        }
        return false;
    }
    

    pub fn clearResources(self: *Self) void {
        self.allLoaded = false;
        _ = GameFeatureImageCacheFactory.releaseAll();
        const featuredAnimationInterfaceFactoryInterfaceFactory: ?*FeaturedAnimationInterfaceFactoryInterfaceFactory = Inheritance.upcast(?*FeaturedAnimationInterfaceFactoryInterfaceFactory, FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance());
        _ = Inheritance.call(featuredAnimationInterfaceFactoryInterfaceFactory.?, "clear", .{  });
        _ = Inheritance.call(FeaturedResourceRelativeRelationshipFactory.getInstance().?, "clear", .{  });
    }
    

    pub fn setGameInitialized(self: *Self, gameInitialized: bool) void {
        self.gameInitialized = gameInitialized;
    }
    

    pub fn isGameInitialized(self: *Self) bool {
        return self.gameInitialized;
    }
    

    pub fn getPortion(self: *Self) i32 {
        return self.portion;
    }
    

    pub fn setInitialized(self: *Self, initialized: bool) void {
        self.initialized = initialized;
    }
    

    pub fn isInitialized(self: *Self) bool {
        return self.initialized;
    }
};

