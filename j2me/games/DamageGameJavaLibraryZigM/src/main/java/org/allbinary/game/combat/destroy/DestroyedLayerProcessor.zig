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
// package org.allbinary.game.combat.destroy

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DestroyEventCircularStaticPool = @import("org/allbinary/game/combat/destroy/event/DestroyEventCircularStaticPool.zig").DestroyEventCircularStaticPool;
const DestroyedEvent = @import("org/allbinary/game/combat/destroy/event/DestroyedEvent.zig").DestroyedEvent;
const DestroyedEventHandler = @import("org/allbinary/game/combat/destroy/event/DestroyedEventHandler.zig").DestroyedEventHandler;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const BasicLayerProcessor = @import("org/allbinary/layer/BasicLayerProcessor.zig").BasicLayerProcessor;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DestroyedLayerProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.combat.destroy.DestroyedLayerProcessor";
    base: BasicLayerProcessor = undefined,
    var DESTROYED_LAYER_PROCESSOR: ?*BasicLayerProcessor = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        DESTROYED_LAYER_PROCESSOR = Inheritance.upcast(?*BasicLayerProcessor, (jclinit_N65923: { Inheritance.clinit(BasicLayerProcessor); break :jclinit_N65923 Inheritance.Declaring(BasicLayerProcessor, "NULL_LAYER_PROCESSOR").NULL_LAYER_PROCESSOR; }));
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
        Inheritance.clinit(BasicLayerProcessor);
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn init() void {
        Self.jclinit();
        DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR = Inheritance.upcast(@TypeOf(DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR), DestroyedLayerProcessor.create());
    }
    

    pub fn getInstance() ?*BasicLayerProcessor {
        Self.jclinit();
        return Inheritance.upcast(?*BasicLayerProcessor, Inheritance.upcast(?*BasicLayerProcessor, DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR));
    }
    

    // throws Exception
    pub fn process(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getList", .{  }));
        const size: i32 = Inheritance.call(list.?, "size", .{  });
        const destroyedEventHandler: ?*DestroyedEventHandler = Inheritance.upcast(?*DestroyedEventHandler, DestroyedEventHandler.getInstance());
        const destroyEventCircularStaticPool: ?*DestroyEventCircularStaticPool = Inheritance.upcast(?*DestroyEventCircularStaticPool, DestroyEventCircularStaticPool.getInstance());
        var destroyedEvent: ?*DestroyedEvent = null;
        var layerInterface: ?*AllBinaryLayer = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const layerInterfaceCanBeNull: ?Object = Inheritance.upcast(?Object, Inheritance.fieldPointer(list.?, "objectArray").*[@intCast(index)]);
            if (!Object.isNull(layerInterfaceCanBeNull)) {
                layerInterface = Inheritance.upcast(@TypeOf(layerInterface), Inheritance.cast(?*AllBinaryLayer, layerInterfaceCanBeNull));
                _ = Inheritance.call(allBinaryLayerManager.?, "remove", .{ layerInterface });
                destroyedEvent = Inheritance.upcast(@TypeOf(destroyedEvent), Inheritance.call(destroyEventCircularStaticPool.?, "getInstanceForLayer", .{ layerInterface }));
                _ = Inheritance.call(destroyedEventHandler.?, "fireEvent", .{ destroyedEvent });
            } else {
                const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
            }
            }
        }
        _ = Inheritance.call(list.?, "clear", .{  });
    }
};

