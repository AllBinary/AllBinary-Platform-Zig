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
// package org.allbinary.game.resource

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const RelativeRelationship = @import("org/allbinary/graphics/RelativeRelationship.zig").RelativeRelationship;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const RelativeLayerRelationship = @import("org/allbinary/layer/relationship/RelativeLayerRelationship.zig").RelativeLayerRelationship;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const FeaturedResourceFactory = @import("org/allbinary/game/resource/FeaturedResourceFactory.zig").FeaturedResourceFactory;
const ResourceRelativeRelationshipFactoryInterface = @import("org/allbinary/game/resource/ResourceRelativeRelationshipFactoryInterface.zig").ResourceRelativeRelationshipFactoryInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const FeaturedResourceRelativeRelationshipFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory";
    base: FeaturedResourceFactory = undefined,
    basicArrayListUtil: ?*BasicArrayListUtil = null,
    var INSTANCE: ?*FeaturedResourceRelativeRelationshipFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        INSTANCE = FeaturedResourceRelativeRelationshipFactory.create();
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
        Inheritance.clinit(FeaturedResourceFactory);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.basicArrayListUtil = Inheritance.upcast(?*BasicArrayListUtil, BasicArrayListUtil.getInstance());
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
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*FeaturedResourceRelativeRelationshipFactory {
        Self.jclinit();
        return Inheritance.upcast(?*FeaturedResourceRelativeRelationshipFactory, Inheritance.upcast(?*FeaturedResourceRelativeRelationshipFactory, FeaturedResourceRelativeRelationshipFactory.INSTANCE));
    }
    

    // throws Exception
    pub fn getRelativeRelationshipList(self: *Self, resource: ?*String, layer: ?*AllBinaryLayer) ?*BasicArrayList {
        const featureReleaseList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "getList", .{  }));
        const size: i32 = Inheritance.call(Inheritance.call(self, "getList", .{  }).?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const featureInterface: ?*ResourceRelativeRelationshipFactoryInterface = Inheritance.upcast(?*ResourceRelativeRelationshipFactoryInterface, Inheritance.cast(?*ResourceRelativeRelationshipFactoryInterface, Inheritance.fieldPointer(featureReleaseList.?, "objectArray").*[@intCast(index)]));
            if (Inheritance.call(featureInterface.?, "isFeature", .{  })) {
                const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(featureInterface.?, "getResourceRelativeRelationshipList", .{ resource }));
                if (!Object.same(list, Inheritance.call(self.basicArrayListUtil.?, "getImmutableInstance", .{  }))) {
                    return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "duplicate", .{ list, layer }));
                }
            }
            }
        }
        std.debug.panic("{any}", .{exception: { _ = .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Not available for current feature selection or Resource: ") }).?, "append", .{ resource }))) }; break :exception error.Exception; }});
    }
    

    // throws Exception
    pub fn duplicate(self: *Self, list: ?*BasicArrayList, layer: ?*AllBinaryLayer) ?*BasicArrayList {
        _ = &self;
        const pointFactory: ?*PointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        const newList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        const size: i32 = Inheritance.call(list.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const relativeRelationship: ?*RelativeRelationship = Inheritance.upcast(?*RelativeRelationship, Inheritance.cast(?*RelativeRelationship, Inheritance.fieldPointer(list.?, "objectArray").*[@intCast(index)]));
            _ = Inheritance.call(newList.?, "add", .{ Inheritance.callStatic(RelativeLayerRelationship, "create3", .{ layer, Inheritance.call(pointFactory.?, "createXY", .{ Inheritance.call(relativeRelationship.?, "getX", .{  }), Inheritance.call(relativeRelationship.?, "getY", .{  }) }), Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }) }) });
            }
        }
        return Inheritance.upcast(?*BasicArrayList, newList);
    }
};

