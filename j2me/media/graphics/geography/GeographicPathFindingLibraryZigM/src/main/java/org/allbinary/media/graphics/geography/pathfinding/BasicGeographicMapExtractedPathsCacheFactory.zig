// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BaseBasicArrayListCache = @import("org/allbinary/logic/util/cache/BaseBasicArrayListCache.zig").BaseBasicArrayListCache;
const BasicArrayListS = @import("org/allbinary/util/BasicArrayListS.zig").BasicArrayListS;
const BasicGeographicMapExtractedPathCacheFactory = @import("org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapExtractedPathCacheFactory.zig").BasicGeographicMapExtractedPathCacheFactory;

pub const BasicGeographicMapExtractedPathsCacheFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory";
    base: BaseBasicArrayListCache = undefined,
    maxConcurrentPaths: i32 = 0,
    maxPaths: i32 = 0,
    var instance: ?*BasicGeographicMapExtractedPathsCacheFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = BasicGeographicMapExtractedPathsCacheFactory.create();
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
        Inheritance.clinit(BaseBasicArrayListCache);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.maxConcurrentPaths = 0;
        this.maxPaths = 0;
    }
    

    pub fn getInstance() ?*BasicGeographicMapExtractedPathsCacheFactory {
        Self.jclinit();
        return Inheritance.upcast(?*BasicGeographicMapExtractedPathsCacheFactory, Inheritance.upcast(?*BasicGeographicMapExtractedPathsCacheFactory, BasicGeographicMapExtractedPathsCacheFactory.instance));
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
    

    pub fn init(self: *Self, maxConcurrentPaths: i32, maxPaths: i32) void {
        if (maxConcurrentPaths != self.maxConcurrentPaths) {
            {
                var index: i32 = maxConcurrentPaths;
                while (index >= self.maxConcurrentPaths) : (index -= 1) {
                _ = Inheritance.call(Inheritance.fieldPointer(self, "list").*.?, "add", .{ Inheritance.callStatic(BasicArrayListS, "create1", .{ maxPaths }) });
                }
            }
            self.maxConcurrentPaths = maxConcurrentPaths;
        }
        self.maxPaths = maxPaths;
    }
    

    pub fn getPaths(self: *Self) ?*BasicArrayList {
        if (Inheritance.call(Inheritance.fieldPointer(self, "list").*.?, "size", .{  }) > 0) {
            return Inheritance.upcast(?*BasicArrayList, Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(self, "list").*.?, "removeAt", .{ 0 }))));
        } else {
            return Inheritance.upcast(?*BasicArrayList, Inheritance.callStatic(BasicArrayListS, "create1", .{ self.maxPaths }));
        }
    }
    

    pub fn release(self: *Self, list: ?*BasicArrayList) void {
        {
            var index: i32 = Inheritance.call(list.?, "size", .{  }) - 1;
            while (index >= 0) : (index -= 1) {
            _ = Inheritance.call(BasicGeographicMapExtractedPathCacheFactory.getInstance().?, "release", .{ Inheritance.cast(?*BasicArrayList, Inheritance.call(list.?, "get", .{ index })) });
            }
        }
        _ = Inheritance.call(list.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "list").*.?, "add", .{ list });
    }
};

