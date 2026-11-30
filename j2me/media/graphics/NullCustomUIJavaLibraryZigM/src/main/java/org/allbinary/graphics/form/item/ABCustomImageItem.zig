// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const NullImage = @import("javax/microedition/lcdui/NullImage.zig").NullImage;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const ABCustomItem = @import("org/allbinary/graphics/form/item/ABCustomItem.zig").ABCustomItem;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ABCustomImageItem = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.form.item.ABCustomImageItem";
    base: ABCustomItem = undefined,
    yOffset: i32 = 0,

    fn initFields(this: *Self) void {
        this.yOffset = 0;
    }
    

    pub fn create6(label: ?*String, image: ?*Image, layout: i32, altText: ?*String, basicColor: ?*BasicColor, yOffset: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit6(label, image, layout, altText, basicColor, yOffset);
        return this;
    }

    pub fn jinit6(this: *Self, label: ?*String, image: ?*Image, layout: i32, altText: ?*String, basicColor: ?*BasicColor, yOffset: i32) void {
        _ = &this;
        _ = image;
        _ = layout;
        _ = altText;
        _ = yOffset;
        Inheritance.construct(&this.base, "create3", .{ label, basicColor, basicColor });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getImage(self: *Self) ?*Image {
        _ = &self;
        return Inheritance.upcast(?*Image, Inheritance.upcast(?*Image, (jclinit_N65878: { Inheritance.clinit(NullImage); break :jclinit_N65878 Inheritance.Declaring(NullImage, "NULL_IMAGE").NULL_IMAGE; })));
    }
};

