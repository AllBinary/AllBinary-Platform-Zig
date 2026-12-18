// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package javax.microedition.lcdui

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const MIDPUtil = @import("org/allbinary/MIDPUtil.zig").MIDPUtil;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;

pub const ChoiceGroupImageFactory = struct {
    const Self = @This();
    pub const java_name = "javax.microedition.lcdui.ChoiceGroupImageFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    multiOff: []i8 = &.{},
    multiOn: []i8 = &.{},
    radioOff: []i8 = &.{},
    radioOn: []i8 = &.{},
    midpUtil: ?*MIDPUtil = null,
    imgMultiOffO: ?*Image = null,
    imgMultiOnO: ?*Image = null,
    imgRadioOffO: ?*Image = null,
    imgRadioOnO: ?*Image = null,
    imgMultiOff: ?*Image = null,
    imgMultiOn: ?*Image = null,
    imgRadioOff: ?*Image = null,
    imgRadioOn: ?*Image = null,
    imageArray: []?*Image = &.{},
    var instance: ?*ChoiceGroupImageFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ChoiceGroupImageFactory.create();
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
        this.multiOff = (allocator.dupe(i8, &[_]i8{ Inheritance.number(i8, -119), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, Inheritance.number(i8, -12), Inheritance.number(i8, -117), 0, 0, 0, 6, 80, 76, 84, 69, Inheritance.number(i8, -1), Inheritance.number(i8, -1), Inheritance.number(i8, -1), Inheritance.number(i8, -69), Inheritance.number(i8, -69), Inheritance.number(i8, -69), Inheritance.number(i8, -57), 75, Inheritance.number(i8, -33), Inheritance.number(i8, -8), 0, 0, 0, 30, 73, 68, 65, 84, 120, Inheritance.number(i8, -38), 99, 96, 96, 96, 96, 12, 101, Inheritance.number(i8, -8), Inheritance.number(i8, -51), Inheritance.number(i8, -32), Inheritance.number(i8, -64), 32, Inheritance.number(i8, -64), Inheritance.number(i8, -60), Inheritance.number(i8, -64), Inheritance.number(i8, -64), Inheritance.number(i8, -128), 11, 51, Inheritance.number(i8, -122), 50, Inheritance.number(i8, -4), 6, 0, 63, 116, 3, 1, 53, Inheritance.number(i8, -108), 39, Inheritance.number(i8, -26), 0, 0, 0, 0, 73, 69, 78, 68, Inheritance.number(i8, -82), 66, 96, Inheritance.number(i8, -126) }) catch unreachable);
        this.multiOn = (allocator.dupe(i8, &[_]i8{ Inheritance.number(i8, -119), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, Inheritance.number(i8, -12), Inheritance.number(i8, -117), 0, 0, 0, 12, 80, 76, 84, 69, Inheritance.number(i8, -1), Inheritance.number(i8, -1), Inheritance.number(i8, -1), Inheritance.number(i8, -69), Inheritance.number(i8, -69), Inheritance.number(i8, -69), 106, 106, 106, 2, 2, 2, 106, Inheritance.number(i8, -103), 14, Inheritance.number(i8, -47), 0, 0, 0, 53, 73, 68, 65, 84, 120, Inheritance.number(i8, -38), 99, 96, 96, 124, Inheritance.number(i8, -64), Inheritance.number(i8, -16), Inheritance.number(i8, -1), Inheritance.number(i8, -77), 3, Inheritance.number(i8, -45), 65, Inheritance.number(i8, -111), 15, 76, 12, 108, 12, 76, 12, Inheritance.number(i8, -4), 12, 76, 12, 18, 12, 76, Inheritance.number(i8, -68), 127, 24, Inheritance.number(i8, -104), 126, 45, 96, 96, Inheritance.number(i8, -7), Inheritance.number(i8, -11), Inheritance.number(i8, -109), Inheritance.number(i8, -127), Inheritance.number(i8, -23), Inheritance.number(i8, -65), 3, 3, Inheritance.number(i8, -29), 127, Inheritance.number(i8, -122), Inheritance.number(i8, -113), 0, 5, 37, 12, Inheritance.number(i8, -34), 1, Inheritance.number(i8, -99), Inheritance.number(i8, -83), 100, 0, 0, 0, 0, 73, 69, 78, 68, Inheritance.number(i8, -82), 66, 96, Inheritance.number(i8, -126) }) catch unreachable);
        this.radioOff = (allocator.dupe(i8, &[_]i8{ Inheritance.number(i8, -119), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, Inheritance.number(i8, -44), Inheritance.number(i8, -62), Inheritance.number(i8, -97), Inheritance.number(i8, -75), 0, 0, 0, 9, 80, 76, 84, 69, Inheritance.number(i8, -1), Inheritance.number(i8, -1), Inheritance.number(i8, -1), Inheritance.number(i8, -69), Inheritance.number(i8, -69), Inheritance.number(i8, -69), 106, 106, 106, Inheritance.number(i8, -44), 13, Inheritance.number(i8, -1), Inheritance.number(i8, -24), 0, 0, 0, 42, 73, 68, 65, 84, 120, Inheritance.number(i8, -38), 99, 96, 90, Inheritance.number(i8, -59), Inheritance.number(i8, -64), 32, Inheritance.number(i8, -63), 48, Inheritance.number(i8, -127), 65, Inheritance.number(i8, -127), 65, Inheritance.number(i8, -127), 41, Inheritance.number(i8, -127), Inheritance.number(i8, -31), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, Inheritance.number(i8, -6), Inheritance.number(i8, -63), 80, Inheritance.number(i8, -64), Inheritance.number(i8, -64), Inheritance.number(i8, -76), Inheritance.number(i8, -118), 1, 0, 113, 24, 5, 61, 73, Inheritance.number(i8, -68), Inheritance.number(i8, -100), 98, 0, 0, 0, 0, 73, 69, 78, 68, Inheritance.number(i8, -82), 66, 96, Inheritance.number(i8, -126) }) catch unreachable);
        this.radioOn = (allocator.dupe(i8, &[_]i8{ Inheritance.number(i8, -119), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, Inheritance.number(i8, -44), Inheritance.number(i8, -62), Inheritance.number(i8, -97), Inheritance.number(i8, -75), 0, 0, 0, 12, 80, 76, 84, 69, Inheritance.number(i8, -1), Inheritance.number(i8, -1), Inheritance.number(i8, -1), Inheritance.number(i8, -69), Inheritance.number(i8, -69), Inheritance.number(i8, -69), 106, 106, 106, 2, 2, 2, 106, Inheritance.number(i8, -103), 14, Inheritance.number(i8, -47), 0, 0, 0, 50, 73, 68, 65, 84, 120, Inheritance.number(i8, -38), 5, Inheritance.number(i8, -63), 65, 13, 0, 32, 12, 4, Inheritance.number(i8, -63), Inheritance.number(i8, -19), Inheritance.number(i8, -11), Inheritance.number(i8, -117), 1, 18, 68, Inheritance.number(i8, -100), 10, 52, 19, 94, 72, 64, 17, 101, Inheritance.number(i8, -122), 44, Inheritance.number(i8, -44), Inheritance.number(i8, -29), 98, Inheritance.number(i8, -52), 89, 77, Inheritance.number(i8, -102), 40, 2, 85, Inheritance.number(i8, -95), Inheritance.number(i8, -73), Inheritance.number(i8, -63), Inheritance.number(i8, -104), Inheritance.number(i8, -63), 37, Inheritance.number(i8, -117), 15, Inheritance.number(i8, -40), 119, 10, 41, 78, 26, Inheritance.number(i8, -79), 59, 0, 0, 0, 0, 73, 69, 78, 68, Inheritance.number(i8, -82), 66, 96, Inheritance.number(i8, -126) }) catch unreachable);
        this.midpUtil = Inheritance.upcast(?*MIDPUtil, MIDPUtil.getInstance());
        this.imgMultiOffO = Inheritance.upcast(?*Image, Inheritance.call(this.midpUtil.?, "createImageFromByteArray", .{ this.multiOff, 0, @as(i32, @intCast(this.multiOff.len)) }));
        this.imgMultiOnO = Inheritance.upcast(?*Image, Inheritance.call(this.midpUtil.?, "createImageFromByteArray", .{ this.multiOn, 0, @as(i32, @intCast(this.multiOn.len)) }));
        this.imgRadioOffO = Inheritance.upcast(?*Image, Inheritance.call(this.midpUtil.?, "createImageFromByteArray", .{ this.radioOff, 0, @as(i32, @intCast(this.radioOff.len)) }));
        this.imgRadioOnO = Inheritance.upcast(?*Image, Inheritance.call(this.midpUtil.?, "createImageFromByteArray", .{ this.radioOn, 0, @as(i32, @intCast(this.radioOn.len)) }));
        this.imgMultiOff = this.imgMultiOffO;
        this.imgMultiOn = this.imgMultiOnO;
        this.imgRadioOff = this.imgRadioOffO;
        this.imgRadioOn = this.imgRadioOnO;
        this.imageArray = (allocator.dupe(?*Image, &[_]?*Image{ Inheritance.upcast(?*Image, this.imgMultiOff), Inheritance.upcast(?*Image, this.imgMultiOn), Inheritance.upcast(?*Image, this.imgRadioOff), Inheritance.upcast(?*Image, this.imgRadioOn) }) catch unreachable);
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
    

    pub fn getInstance() ?*ChoiceGroupImageFactory {
        Self.jclinit();
        return Inheritance.upcast(?*ChoiceGroupImageFactory, Inheritance.upcast(?*ChoiceGroupImageFactory, ChoiceGroupImageFactory.instance));
    }
    

    pub fn getImageArray(self: *Self) []?*Image {
        return self.imageArray;
    }
    

    pub fn init(self: *Self, imageArray: []?*Image) void {
        self.imgMultiOff = Inheritance.upcast(@TypeOf(self.imgMultiOff), imageArray[@intCast(0)]);
        self.imageArray[@intCast(0)] = Inheritance.upcast(@TypeOf(self.imageArray[@intCast(0)]), self.imgMultiOff);
        self.imgMultiOn = Inheritance.upcast(@TypeOf(self.imgMultiOn), imageArray[@intCast(1)]);
        self.imageArray[@intCast(1)] = Inheritance.upcast(@TypeOf(self.imageArray[@intCast(1)]), self.imgMultiOn);
        self.imgRadioOff = Inheritance.upcast(@TypeOf(self.imgRadioOff), imageArray[@intCast(2)]);
        self.imageArray[@intCast(2)] = Inheritance.upcast(@TypeOf(self.imageArray[@intCast(2)]), self.imgRadioOff);
        self.imgRadioOn = Inheritance.upcast(@TypeOf(self.imgRadioOn), imageArray[@intCast(3)]);
        self.imageArray[@intCast(3)] = Inheritance.upcast(@TypeOf(self.imageArray[@intCast(3)]), self.imgRadioOn);
    }
};

