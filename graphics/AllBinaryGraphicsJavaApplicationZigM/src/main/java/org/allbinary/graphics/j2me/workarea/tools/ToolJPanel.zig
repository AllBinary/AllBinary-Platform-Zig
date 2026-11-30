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
// package org.allbinary.graphics.j2me.workarea.tools

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Font = @import("java/awt/Font.zig").Font;
// const GridLayout = @import("java/awt/GridLayout.zig").GridLayout;
// const MouseAdapter = @import("java/awt/event/MouseAdapter.zig").MouseAdapter;
// const MouseEvent = @import("java/awt/event/MouseEvent.zig").MouseEvent;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JList = @import("javax/swing/JList.zig").JList;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
const LinesGraphicItem = @import("org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem.zig").LinesGraphicItem;
const ToolFactory = @import("org/allbinary/graphics/j2me/workarea/tools/ToolFactory.zig").ToolFactory;

pub const ToolJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel";
    base: JPanel = undefined,
    arcJButton: ?*JButton = null,
    charJButton: ?*JButton = null,
    colorJList: ?*JList = null,
    colorJPanel: ?*JPanel = null,
    dottedArcJButton: ?*JButton = null,
    dottedFillArcJButton: ?*JButton = null,
    dottedFillRectJButton: ?*JButton = null,
    dottedFillRountRectJButton: ?*JButton = null,
    dottedLineJButton: ?*JButton = null,
    dottedRectButton: ?*JButton = null,
    fillArcJButton: ?*JButton = null,
    fillRectJButton: ?*JButton = null,
    fillRoundRectJButton: ?*JButton = null,
    imageJButton: ?*JButton = null,
    lineJButton: ?*JButton = null,
    rectJButton: ?*JButton = null,
    roundRectJButton: ?*JButton = null,
    stringJButton: ?*JButton = null,

    fn initFields(this: *Self) void {
        this.arcJButton = null;
        this.charJButton = null;
        this.colorJList = null;
        this.colorJPanel = null;
        this.dottedArcJButton = null;
        this.dottedFillArcJButton = null;
        this.dottedFillRectJButton = null;
        this.dottedFillRountRectJButton = null;
        this.dottedLineJButton = null;
        this.dottedRectButton = null;
        this.fillArcJButton = null;
        this.fillRectJButton = null;
        this.fillRoundRectJButton = null;
        this.imageJButton = null;
        this.lineJButton = null;
        this.rectJButton = null;
        this.roundRectJButton = null;
        this.stringJButton = null;
    }
    

    pub fn create() *Self {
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
        _ = this.initComponents();
        Inheritance.bindOverrides(this);
    }
    

    pub fn initComponents(self: *Self) void {
        self.lineJButton = JButton.create();
        self.rectJButton = JButton.create();
        self.arcJButton = JButton.create();
        self.stringJButton = JButton.create();
        self.charJButton = JButton.create();
        self.roundRectJButton = JButton.create();
        self.imageJButton = JButton.create();
        self.fillArcJButton = JButton.create();
        self.fillRectJButton = JButton.create();
        self.fillRoundRectJButton = JButton.create();
        self.dottedLineJButton = JButton.create();
        self.dottedRectButton = JButton.create();
        self.dottedArcJButton = JButton.create();
        self.dottedFillRectJButton = JButton.create();
        self.dottedFillArcJButton = JButton.create();
        self.dottedFillRountRectJButton = JButton.create();
        self.colorJPanel = JPanel.create();
        self.colorJList = JList.create();
        _ = Inheritance.call(self, "setLayout", .{ Inheritance.callStatic(GridLayout, "create2", .{ 17, 1 }) });
        _ = Inheritance.call(self.lineJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.lineJButton.?, "setText", .{ LinesGraphicItem.getStaticName() });
        _ = Inheritance.call(self.lineJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous1.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.lineJButton });
        _ = Inheritance.call(self.rectJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.rectJButton.?, "setText", .{ String.literal("Rect") });
        _ = Inheritance.call(self.rectJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous2.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.rectJButton });
        _ = Inheritance.call(self.arcJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.arcJButton.?, "setText", .{ String.literal("Arc") });
        _ = Inheritance.call(self.arcJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous3.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.arcJButton });
        _ = Inheritance.call(self.stringJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.stringJButton.?, "setText", .{ String.literal("String") });
        _ = Inheritance.call(self.stringJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous4.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.stringJButton });
        _ = Inheritance.call(self.charJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.charJButton.?, "setText", .{ String.literal("Char") });
        _ = Inheritance.call(self.charJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous5.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.charJButton });
        _ = Inheritance.call(self.roundRectJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.roundRectJButton.?, "setText", .{ String.literal("Round Rect") });
        _ = Inheritance.call(self.roundRectJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous6.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.roundRectJButton });
        _ = Inheritance.call(self.imageJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.imageJButton.?, "setText", .{ String.literal("Image") });
        _ = Inheritance.call(self.imageJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous7.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.imageJButton });
        _ = Inheritance.call(self.fillArcJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.fillArcJButton.?, "setText", .{ String.literal("Fill Arc") });
        _ = Inheritance.call(self.fillArcJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous8.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.fillArcJButton });
        _ = Inheritance.call(self.fillRectJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.fillRectJButton.?, "setText", .{ String.literal("Fill Rect") });
        _ = Inheritance.call(self.fillRectJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous9.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.fillRectJButton });
        _ = Inheritance.call(self.fillRoundRectJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.fillRoundRectJButton.?, "setText", .{ String.literal("Fill Rnd Rect") });
        _ = Inheritance.call(self.fillRoundRectJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous10.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.fillRoundRectJButton });
        _ = Inheritance.call(self.dottedLineJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.dottedLineJButton.?, "setText", .{ String.literal("Dot Line") });
        _ = Inheritance.call(self.dottedLineJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous11.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.dottedLineJButton });
        _ = Inheritance.call(self.dottedRectButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.dottedRectButton.?, "setText", .{ String.literal("Dot Rect") });
        _ = Inheritance.call(self.dottedRectButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous12.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.dottedRectButton });
        _ = Inheritance.call(self.dottedArcJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.dottedArcJButton.?, "setText", .{ String.literal("Dot Arc") });
        _ = Inheritance.call(self.dottedArcJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous13.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.dottedArcJButton });
        _ = Inheritance.call(self.dottedFillRectJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.dottedFillRectJButton.?, "setText", .{ String.literal("Dot Fill Rect") });
        _ = Inheritance.call(self.dottedFillRectJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous14.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.dottedFillRectJButton });
        _ = Inheritance.call(self.dottedFillArcJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.dottedFillArcJButton.?, "setText", .{ String.literal("Dot Fill Arc") });
        _ = Inheritance.call(self.dottedFillArcJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous15.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.dottedFillArcJButton });
        _ = Inheritance.call(self.dottedFillRountRectJButton.?, "setFont", .{ Inheritance.callStatic(Font, "create3", .{ String.literal("Dialog"), 0, 10 }) });
        _ = Inheritance.call(self.dottedFillRountRectJButton.?, "setText", .{ String.literal("Dot Fill Rnd Rect") });
        _ = Inheritance.call(self.dottedFillRountRectJButton.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous16.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.dottedFillRountRectJButton });
        _ = Inheritance.call(self.colorJPanel.?, "setLayout", .{ Inheritance.callStatic(GridLayout, "create2", .{ 1, 1 }) });
        _ = Inheritance.call(self.colorJPanel.?, "add", .{ self.colorJList });
        _ = Inheritance.call(self, "add", .{ self.colorJPanel });
    }
    

    pub fn dottedFillRountRectJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.dottedFillRountRectJButton.?.getText() });
    }
    

    pub fn dottedFillArcJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.dottedFillArcJButton.?.getText() });
    }
    

    pub fn dottedFillRectJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.dottedFillRectJButton.?.getText() });
    }
    

    pub fn dottedArcJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.dottedArcJButton.?.getText() });
    }
    

    pub fn dottedRectButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.dottedRectButton.?.getText() });
    }
    

    pub fn dottedLineJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.dottedLineJButton.?.getText() });
    }
    

    pub fn fillRoundRectJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.fillRoundRectJButton.?.getText() });
    }
    

    pub fn fillRectJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.fillRectJButton.?.getText() });
    }
    

    pub fn fillArcJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.fillArcJButton.?.getText() });
    }
    

    pub fn imageJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.imageJButton.?.getText() });
    }
    

    pub fn roundRectJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.roundRectJButton.?.getText() });
    }
    

    pub fn charJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.charJButton.?.getText() });
    }
    

    pub fn stringJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.stringJButton.?.getText() });
    }
    

    pub fn arcJButtonMousePressed(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.arcJButton.?.getText() });
    }
    

    pub fn rectJButtonMouseClicked(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.rectJButton.?.getText() });
    }
    

    pub fn lineJButtonMouseClicked(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = Inheritance.call(ToolFactory.getInstance().?, "setSelectedTool", .{ self.lineJButton.?.getText() });
    }

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$1";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mouseClicked(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "lineJButtonMouseClicked", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$2";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mouseClicked(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "rectJButtonMouseClicked", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$3";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "arcJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$4";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "stringJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous5 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$5";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "charJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous6 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$6";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "roundRectJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous7 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$7";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "imageJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous8 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$8";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "fillArcJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous9 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$9";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "fillRectJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous10 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$10";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "fillRoundRectJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous11 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$11";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "dottedLineJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous12 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$12";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "dottedRectButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous13 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$13";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "dottedArcJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous14 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$14";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "dottedFillRectJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous15 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$15";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "dottedFillArcJButtonMousePressed", .{ evt });
            }
    };

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous16 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel$16";
        base: MouseAdapter = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn mousePressed(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "dottedFillRountRectJButtonMousePressed", .{ evt });
            }
    };
};

