// Generated Code Do Not Modify
// package org.allbinary.graphics.form

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const RectangleFactory = @import("org/allbinary/graphics/RectangleFactory.zig").RectangleFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const CanvasStrings = @import("org/allbinary/graphics/displayable/CanvasStrings.zig").CanvasStrings;
const ABCustomItem = @import("org/allbinary/graphics/form/item/ABCustomItem.zig").ABCustomItem;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const ABCustomForm = @import("org/allbinary/graphics/form/ABCustomForm.zig").ABCustomForm;
const FormType = @import("org/allbinary/graphics/form/FormType.zig").FormType;
const FormTypeFactory = @import("org/allbinary/graphics/form/FormTypeFactory.zig").FormTypeFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PaintableForm = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.form.PaintableForm";
    base: ABCustomForm = undefined,
    canvasStrings: ?*CanvasStrings = null,
    rectangle: ?*Rectangle = null,
    x: i32 = 0,
    y: i32 = 0,
    formType: ?*FormType = null,
    var NULL_PAINTABLE_FORM: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_PAINTABLE_FORM = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        Inheritance.clinit(ABCustomForm);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.canvasStrings = Inheritance.upcast(?*CanvasStrings, CanvasStrings.getInstance());
        this.rectangle = Inheritance.upcast(?*Rectangle, (jclinit_N66225: { Inheritance.clinit(RectangleFactory); break :jclinit_N66225 Inheritance.Declaring(RectangleFactory, "SINGLETON").SINGLETON; }));
        this.x = 0;
        this.y = 0;
        this.formType = Inheritance.upcast(?*FormType, Inheritance.fieldPointer(FormTypeFactory.getInstance().?, "NULL_FORM_TYPE").*);
    }
    

    pub fn getNullPaintableForm() ?*PaintableForm {
        Self.jclinit();
        if (Object.same(PaintableForm.NULL_PAINTABLE_FORM, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            PaintableForm.NULL_PAINTABLE_FORM = Inheritance.upcast(@TypeOf(PaintableForm.NULL_PAINTABLE_FORM), Inheritance.callStatic(PaintableForm, "create4", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, array_N66024: { const array_N66024_array = Inheritance.allocateArray(?*ABCustomItem, @intCast(0)) catch unreachable; @memset(array_N66024_array, null); break :array_N66024 array_N66024_array; }, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "BLACK").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "WHITE").* }));
        }
        return Inheritance.upcast(?*PaintableForm, Inheritance.upcast(?*PaintableForm, Inheritance.cast(?*PaintableForm, PaintableForm.NULL_PAINTABLE_FORM)));
    }
    

    pub fn create4(title: ?*String, items: []?*ABCustomItem, backgroundBasicColor: ?*BasicColor, foregroundBasicColor: ?*BasicColor) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(title, items, backgroundBasicColor, foregroundBasicColor);
        return this;
    }

    pub fn jinit4(this: *Self, title: ?*String, items: []?*ABCustomItem, backgroundBasicColor: ?*BasicColor, foregroundBasicColor: ?*BasicColor) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ title, items, backgroundBasicColor, foregroundBasicColor });
        this.initFields();
        _ = Inheritance.call(this, "setSelectedIndex", .{ 0 });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self, rectangle: ?*Rectangle, formType: ?*FormType) void {
        self.rectangle = rectangle;
        const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(self.rectangle.?, "getPoint", .{  }));
        self.x = Inheritance.call(point.?, "getX", .{  });
        self.y = Inheritance.call(point.?, "getY", .{  });
        self.formType = formType;
    }
    

    pub fn getWidth(self: *Self) i32 {
        return Inheritance.call(self.rectangle.?, "getWidth", .{  });
    }
};

