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
// package org.allbinary.logic.system.os.android

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Context = @import("android/content/Context.zig").Context;
// const Build = @import("android/os/Build.zig").Build;
const ResourceUtil = @import("org/allbinary/data/resource/ResourceUtil.zig").ResourceUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;

pub const AndroidSystemProperties = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.os.android.AndroidSystemProperties";
    commonStrings: ?*CommonStrings = null,
    var SINGLETON: ?*AndroidSystemProperties = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = Inheritance.callStatic(AndroidSystemProperties, "create1", .{ Inheritance.receiverOf(ResourceUtil.getInstance().?, "getContext").getContext() });
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
    }
    

    pub fn getInstance() ?*AndroidSystemProperties {
        Self.jclinit();
        return Inheritance.upcast(?*AndroidSystemProperties, Inheritance.upcast(?*AndroidSystemProperties, AndroidSystemProperties.SINGLETON));
    }
    

    pub fn create1(context: ?*Context) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(context);
        return this;
    }

    pub fn jinit1(this: *Self, context: ?*Context) void {
        _ = &this;
        _ = context;
        this.initFields();
    }
    

    pub fn getDeviceId(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
    }
    

    pub fn getDeviceSoftwareVersion(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getLine1Number(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getNetworkCountryIso(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getNetworkOperator(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getNetworkOperatorName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getSimCountryIso(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getSimOperator(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getSimOperatorName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getSimSerialNumber(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getSubscriberId(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getVoiceMailAlphaTag(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getVoiceMailNumber(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DISABLE").*));
    }
    

    pub fn getNetworkType(self: *Self) i32 {
        _ = &self;
        return -1;
    }
    

    pub fn getPhoneType(self: *Self) i32 {
        _ = &self;
        return -1;
    }
    

    pub fn getBoard(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N66740: { Inheritance.clinit(Build); break :jclinit_N66740 Inheritance.Declaring(Build, "BOARD").BOARD; })));
    }
    

    pub fn getBrand(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N66794: { Inheritance.clinit(Build); break :jclinit_N66794 Inheritance.Declaring(Build, "BRAND").BRAND; })));
    }
    

    pub fn getDevice(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N66844: { Inheritance.clinit(Build); break :jclinit_N66844 Inheritance.Declaring(Build, "DEVICE").DEVICE; })));
    }
    

    pub fn getFingerprint(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N66898: { Inheritance.clinit(Build); break :jclinit_N66898 Inheritance.Declaring(Build, "FINGERPRINT").FINGERPRINT; })));
    }
    

    pub fn getHost(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N66952: { Inheritance.clinit(Build); break :jclinit_N66952 Inheritance.Declaring(Build, "HOST").HOST; })));
    }
    

    pub fn getId(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N67002: { Inheritance.clinit(Build); break :jclinit_N67002 Inheritance.Declaring(Build, "ID").ID; })));
    }
    

    pub fn getModel(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N67052: { Inheritance.clinit(Build); break :jclinit_N67052 Inheritance.Declaring(Build, "MODEL").MODEL; })));
    }
    

    pub fn getProduct(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N67102: { Inheritance.clinit(Build); break :jclinit_N67102 Inheritance.Declaring(Build, "PRODUCT").PRODUCT; })));
    }
    

    pub fn getTags(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N67152: { Inheritance.clinit(Build); break :jclinit_N67152 Inheritance.Declaring(Build, "TAGS").TAGS; })));
    }
    

    pub fn getTime(self: *Self) i64 {
        _ = &self;
        return (jclinit_N67202: { Inheritance.clinit(Build); break :jclinit_N67202 Inheritance.Declaring(Build, "TIME").TIME; });
    }
    

    pub fn getType(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N67248: { Inheritance.clinit(Build); break :jclinit_N67248 Inheritance.Declaring(Build, "TYPE").TYPE; })));
    }
    

    pub fn getUser(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, (jclinit_N67298: { Inheritance.clinit(Build); break :jclinit_N67298 Inheritance.Declaring(Build, "USER").USER; })));
    }
};

