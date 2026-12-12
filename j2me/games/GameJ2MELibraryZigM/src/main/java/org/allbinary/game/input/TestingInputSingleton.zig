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
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const AllBinaryGameLayer = @import("org/allbinary/game/layer/AllBinaryGameLayer.zig").AllBinaryGameLayer;
const RectangleFactory = @import("org/allbinary/graphics/RectangleFactory.zig").RectangleFactory;
const NullPaintable = @import("org/allbinary/graphics/paint/NullPaintable.zig").NullPaintable;
const PaintableInterface = @import("org/allbinary/graphics/paint/PaintableInterface.zig").PaintableInterface;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const ViewPosition = @import("org/allbinary/view/ViewPosition.zig").ViewPosition;
const GameInputInterface = @import("org/allbinary/game/input/GameInputInterface.zig").GameInputInterface;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const GameInputProcessorUtil = @import("org/allbinary/game/input/GameInputProcessorUtil.zig").GameInputProcessorUtil;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const TestInputInterface = @import("org/allbinary/game/input/TestInputInterface.zig").TestInputInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TestingInputSingleton = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.TestingInputSingleton";
    pub const java_interfaces = .{ GameInputInterface };
    base: AllBinaryGameLayer = undefined,
    inputProcessorArray: []?*GameInputProcessor = &.{},
    testInputPaintable: ?*PaintableInterface = null,
    // Implements GameInputInterface
    var instance: ?*TestingInputSingleton = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TestingInputSingleton.create();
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
        Inheritance.clinit(AllBinaryGameLayer);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.inputProcessorArray = array_N66033: { const array_N66033_array = allocator.alloc(?*GameInputProcessor, @intCast(Inheritance.fieldPointer(InputFactory.getInstance().?, "MAX").*)) catch unreachable; @memset(array_N66033_array, null); break :array_N66033 array_N66033_array; };
        this.testInputPaintable = Inheritance.upcast(?*PaintableInterface, NullPaintable.getInstance());
    }
    

    pub fn getInstance() ?*TestingInputSingleton {
        Self.jclinit();
        return Inheritance.upcast(?*TestingInputSingleton, Inheritance.upcast(?*TestingInputSingleton, TestingInputSingleton.instance));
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
        Inheritance.construct(&this.base, "create3", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66134: { Inheritance.clinit(RectangleFactory); break :jclinit_N66134 Inheritance.Declaring(RectangleFactory, "SINGLETON").SINGLETON; }), ViewPosition.getInstanceD() });
        this.initFields();
        _ = Inheritance.callStatic(GameInputProcessorUtil, "init", .{ this.inputProcessorArray });
        Inheritance.bindOverrides(this);
    }
    

    pub fn initInputProcessors(self: *Self) void {
        _ = &self;
    }
    

    pub fn initInputProcessorsForTestInput(self: *Self, aTestInputInterface: ?*TestInputInterface) void {
        const testInputInterface: ?*TestInputInterface = aTestInputInterface;
        self.testInputPaintable = Inheritance.upcast(@TypeOf(self.testInputPaintable), testInputInterface);
        self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "UP").UP)] = Inheritance.upcast(@TypeOf(self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "UP").UP)]), Inheritance.upcast(?*GameInputProcessor, Anonymous1.create(self, testInputInterface)));
        self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "DOWN").DOWN)] = Inheritance.upcast(@TypeOf(self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "DOWN").DOWN)]), Inheritance.upcast(?*GameInputProcessor, Anonymous2.create(self, testInputInterface)));
        self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "LEFT").LEFT)] = Inheritance.upcast(@TypeOf(self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "LEFT").LEFT)]), Inheritance.upcast(?*GameInputProcessor, Anonymous3.create(self, testInputInterface)));
        self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "RIGHT").RIGHT)] = Inheritance.upcast(@TypeOf(self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "RIGHT").RIGHT)]), Inheritance.upcast(?*GameInputProcessor, Anonymous4.create(self, testInputInterface)));
        self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM7").KEY_NUM7)] = Inheritance.upcast(@TypeOf(self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM7").KEY_NUM7)]), Inheritance.upcast(?*GameInputProcessor, Anonymous5.create(self, testInputInterface)));
        self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM9").KEY_NUM9)] = Inheritance.upcast(@TypeOf(self.inputProcessorArray[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM9").KEY_NUM9)]), Inheritance.upcast(?*GameInputProcessor, Anonymous6.create(self, testInputInterface)));
        _ = Inheritance.callStatic(GameInputProcessorUtil, "init", .{ self.inputProcessorArray });
    }
    

    // throws Exception
    pub fn processInputList(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager, list: ?*BasicArrayList) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        var key: i32 = 0;
        var gameKeyEvent: ?*GameKeyEvent = null;
        const size: i32 = list.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            gameKeyEvent = Inheritance.upcast(@TypeOf(gameKeyEvent), (Inheritance.cast(?*GameKeyEvent, Inheritance.fieldPointer(list.?, "objectArray").*[@intCast(index)])));
            key = Inheritance.receiver(gameKeyEvent.?, "getKey").getKey();
            _ = Inheritance.call(self.inputProcessorArray[@intCast(key)].?, "processEvent", .{ allbinaryLayerManager, (jclinit_N67584: { Inheritance.clinit(GameKeyEvent); break :jclinit_N67584 Inheritance.Declaring(GameKeyEvent, "NONE").NONE; }) });
            }
        }
    }
    

    // throws Exception
    pub fn processInput(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.call(self, "processInputList", .{ allbinaryLayerManager, Inheritance.receiver(self, "getGameKeyEventList").getGameKeyEventList() });
        _ = Inheritance.receiverOf(Inheritance.receiver(self, "getGameKeyEventList").getGameKeyEventList().?, "clear").clear();
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.call(self.testInputPaintable.?, "paint", .{ graphics });
    }
    

    pub fn implmentsGameInputInterface(self: *Self) bool {
        _ = &self;
        return true;
    }

    // Java anonymous class body: new GameInputProcessor() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.input.TestingInputSingleton$1";
        base: GameInputProcessor = undefined,
        jouter: ?*Self = null,
        jcapture_testInputInterface: ?*TestInputInterface = undefined,

        pub fn create(jouter: ?*Self, jcapture_testInputInterface: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_testInputInterface = jcapture_testInputInterface;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            // throws Exception
            pub fn processEvent(jself: *Self1, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const testInputInterface = jself.jcapture_testInputInterface; _ = &testInputInterface;
                _ = allbinaryLayerManager;
                _ = gameKeyEvent;
                _ = &self;
                _ = Inheritance.receiver(testInputInterface.?, "up").up();
            }
    };

    // Java anonymous class body: new GameInputProcessor() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.input.TestingInputSingleton$2";
        base: GameInputProcessor = undefined,
        jouter: ?*Self = null,
        jcapture_testInputInterface: ?*TestInputInterface = undefined,

        pub fn create(jouter: ?*Self, jcapture_testInputInterface: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_testInputInterface = jcapture_testInputInterface;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            // throws Exception
            pub fn processEvent(jself: *Self1, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const testInputInterface = jself.jcapture_testInputInterface; _ = &testInputInterface;
                _ = allbinaryLayerManager;
                _ = gameKeyEvent;
                _ = &self;
                _ = Inheritance.receiver(testInputInterface.?, "down").down();
            }
    };

    // Java anonymous class body: new GameInputProcessor() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.input.TestingInputSingleton$3";
        base: GameInputProcessor = undefined,
        jouter: ?*Self = null,
        jcapture_testInputInterface: ?*TestInputInterface = undefined,

        pub fn create(jouter: ?*Self, jcapture_testInputInterface: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_testInputInterface = jcapture_testInputInterface;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            // throws Exception
            pub fn processEvent(jself: *Self1, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const testInputInterface = jself.jcapture_testInputInterface; _ = &testInputInterface;
                _ = allbinaryLayerManager;
                _ = gameKeyEvent;
                _ = &self;
                _ = Inheritance.receiver(testInputInterface.?, "left").left();
            }
    };

    // Java anonymous class body: new GameInputProcessor() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.input.TestingInputSingleton$4";
        base: GameInputProcessor = undefined,
        jouter: ?*Self = null,
        jcapture_testInputInterface: ?*TestInputInterface = undefined,

        pub fn create(jouter: ?*Self, jcapture_testInputInterface: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_testInputInterface = jcapture_testInputInterface;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            // throws Exception
            pub fn processEvent(jself: *Self1, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const testInputInterface = jself.jcapture_testInputInterface; _ = &testInputInterface;
                _ = allbinaryLayerManager;
                _ = gameKeyEvent;
                _ = &self;
                _ = Inheritance.receiver(testInputInterface.?, "right").right();
            }
    };

    // Java anonymous class body: new GameInputProcessor() { ... }
    pub const Anonymous5 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.input.TestingInputSingleton$5";
        base: GameInputProcessor = undefined,
        jouter: ?*Self = null,
        jcapture_testInputInterface: ?*TestInputInterface = undefined,

        pub fn create(jouter: ?*Self, jcapture_testInputInterface: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_testInputInterface = jcapture_testInputInterface;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            // throws Exception
            pub fn processEvent(jself: *Self1, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const testInputInterface = jself.jcapture_testInputInterface; _ = &testInputInterface;
                _ = allbinaryLayerManager;
                _ = gameKeyEvent;
                _ = &self;
                _ = Inheritance.receiver(testInputInterface.?, "strafeLeft").strafeLeft();
            }
    };

    // Java anonymous class body: new GameInputProcessor() { ... }
    pub const Anonymous6 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.input.TestingInputSingleton$6";
        base: GameInputProcessor = undefined,
        jouter: ?*Self = null,
        jcapture_testInputInterface: ?*TestInputInterface = undefined,

        pub fn create(jouter: ?*Self, jcapture_testInputInterface: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_testInputInterface = jcapture_testInputInterface;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            // throws Exception
            pub fn processEvent(jself: *Self1, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const testInputInterface = jself.jcapture_testInputInterface; _ = &testInputInterface;
                _ = allbinaryLayerManager;
                _ = gameKeyEvent;
                _ = &self;
                _ = Inheritance.receiver(testInputInterface.?, "strafeRight").strafeRight();
            }
    };
};

