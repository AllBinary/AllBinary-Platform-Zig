// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.emulator.device

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Font = @import("javax/microedition/lcdui/Font.zig").Font;
const AvianUtil = @import("org/allbinary/AvianUtil.zig").AvianUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const TrueTypeFontUtilBase = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.emulator.device.TrueTypeFontUtilBase";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    shortPattern: ?*String = null,
    patternAsBytes: []i8 = &.{},
    pattern: ?*String = null,
    charArray: []i16 = &.{},
    _characterWidth: []i32 = &.{},
    characterArray: []u16 = &.{},
    size: i32 = 0,
    lastCapIndex: i32 = 0,
    currentFont: ?*Font = null,
    scale: i32 = 0,
    CELLS_PER_ROW: i32 = 0,
    fontSize: i32 = 0,
    baseCharWidth: i32 = 0,
    cellSize: i32 = 0,
    textureSize: i32 = 0,
    actualCellsPerRow: i32 = 0,

    fn initFields(this: *Self) void {
        
        this.patternAsBytes = (allocator.dupe(i8, &[_]i8{ 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, Inheritance.number(i8, -62), Inheritance.number(i8, -84), Inheritance.number(i8, -62), Inheritance.number(i8, -84), 34, Inheritance.number(i8, -62), Inheritance.number(i8, -93), Inheritance.number(i8, -62), Inheritance.number(i8, -93), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, Inheritance.number(i8, -62), Inheritance.number(i8, -82), Inheritance.number(i8, -62), Inheritance.number(i8, -82), Inheritance.number(i8, -62), Inheritance.number(i8, -87), Inheritance.number(i8, -62), Inheritance.number(i8, -87) }) catch unreachable);
        this.pattern = Inheritance.callStatic(String, "create1", .{ this.patternAsBytes });
        this.charArray = (allocator.dupe(i16, &[_]i16{ 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x6f, 0x50, 0x56, 0x6b, 0x51, 0x52, 0x5a, 0x6a, 0x5c, 0x60, 0x5b, 0x62, 0x72, 0x63, 0x4b, 0x73, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8, 0x9, 0xa, 0x6c, 0x69, 0x74, 0x64, 0x75, 0x4c, 0x70, 0xb, 0xc, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x28, 0x29, 0x2a, 0x65, 0x76, 0x66, 0x59, 0x61, 0x53, 0x2b, 0x2c, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3a, 0x3b, 0x3c, 0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4a, 0x67, 0x77, 0x68, 0x71, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x58, 0x0, 0x0, 0x0, 0x0, 0x0, 0x7b, 0x0, 0x0, 0x55, 0x0, 0x79, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0 }) catch unreachable);
        this._characterWidth = array_N67509: { const array_N67509_array = Inheritance.allocateArray(i32, @intCast(Inheritance.call(this.pattern.?, "length", .{  }))) catch unreachable; @memset(array_N67509_array, 0); break :array_N67509 array_N67509_array; };
        this.characterArray = array_N67578: { const array_N67578_array = Inheritance.allocateArray(u16, @intCast(1)) catch unreachable; @memset(array_N67578_array, 0); break :array_N67578 array_N67578_array; };
        this.size = Inheritance.call(this.pattern.?, "length", .{  });
        this.lastCapIndex = Inheritance.call(this.pattern.?, "indexOf", .{ 'Z' });
        this.currentFont = Inheritance.upcast(?*Font, Font.getDefaultFont());
        
        
        
        
        
        
        
    }
    

    pub fn create1(scale: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(scale);
        return this;
    }

    pub fn jinit1(this: *Self, scale: i32) void {
        _ = &this;
        this.initFields();
        var shortPattern: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        if (AvianUtil.isAvian()) {
            const shortPatterAsByteArray: []i8 = (allocator.dupe(i8, &[_]i8{ 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, Inheritance.number(i8, -62), Inheritance.number(i8, -84), Inheritance.number(i8, -62), Inheritance.number(i8, -84), 34, Inheritance.number(i8, -62), Inheritance.number(i8, -93), Inheritance.number(i8, -62), Inheritance.number(i8, -93), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, Inheritance.number(i8, -62), Inheritance.number(i8, -82), Inheritance.number(i8, -62), Inheritance.number(i8, -82), Inheritance.number(i8, -62), Inheritance.number(i8, -87), Inheritance.number(i8, -62), Inheritance.number(i8, -87) }) catch unreachable);
            shortPattern = Inheritance.callStatic(String, "create1", .{ shortPatterAsByteArray });
        } else {
            const shortPatterAsByteArray: []i8 = (allocator.dupe(i8, &[_]i8{ 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, Inheritance.number(i8, -62), Inheritance.number(i8, -84), 34, Inheritance.number(i8, -62), Inheritance.number(i8, -93), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, Inheritance.number(i8, -62), Inheritance.number(i8, -82), Inheritance.number(i8, -62), Inheritance.number(i8, -87) }) catch unreachable);
            shortPattern = Inheritance.callStatic(String, "create1", .{ shortPatterAsByteArray });
        }
        this.shortPattern = shortPattern;
        this.scale = scale;
        this.CELLS_PER_ROW = 16;
        this.fontSize = (20 + 6) * this.scale;
        this.baseCharWidth = this.fontSize + (6 * this.scale);
        this.cellSize = this.fontSize + (6 * this.scale);
        this.textureSize = Inheritance.call(this, "getAsTextureSize", .{ this.CELLS_PER_ROW * this.cellSize });
        this.actualCellsPerRow = @divTrunc(this.textureSize, this.cellSize);
    }
    

    pub fn getAsTextureSize(self: *Self, textureSizeParameter: i32) i32 {
        var textureSize = textureSizeParameter;
        _ = &self;
        if (textureSize <= 64) {
            textureSize = 64;
        } else if (textureSize <= 128) {
            textureSize = 128;
        } else if (textureSize <= 256) {
            textureSize = 256;
        } else if (textureSize <= 512) {
            textureSize = 512;
        } else if (textureSize <= 1024) {
            textureSize = 1024;
        }
        return textureSize;
    }
    

    pub fn getCellSize(self: *Self, cellSizeParameter: i32) i32 {
        var cellSize = cellSizeParameter;
        _ = &self;
        if (cellSize <= 16) {
            cellSize = 16;
        } else if (cellSize <= 32) {
            cellSize = 32;
        } else if (cellSize <= 64) {
            cellSize = 64;
        } else if (cellSize <= 128) {
            cellSize = 128;
        } else if (cellSize <= 256) {
            cellSize = 256;
        }
        return cellSize;
    }
    

    pub fn getYOffset(self: *Self) i32 {
        return ((self.scale - 1) * self.cellSize);
    }
};

