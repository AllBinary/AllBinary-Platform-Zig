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
// package org.allbinary.gui.dialog

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ARunnable = @import("org/allbinary/thread/ARunnable.zig").ARunnable;
// const EventQueue = @import("java/awt/EventQueue.zig").EventQueue;
// const Frame = @import("java/awt/Frame.zig").Frame;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JDialog = @import("javax/swing/JDialog.zig").JDialog;
// const JFrame = @import("javax/swing/JFrame.zig").JFrame;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const WindowConstants = @import("javax/swing/WindowConstants.zig").WindowConstants;
const CloseJDialogListenerInterface = @import("org/allbinary/gui/dialog/CloseJDialogListenerInterface.zig").CloseJDialogListenerInterface;
const Short = @import("java/lang/Short.zig").Short;

pub const BasicTextJDialog = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gui.dialog.BasicTextJDialog";
    base: JDialog = undefined,
    closeListenerInterface: ?*CloseJDialogListenerInterface = null,
    jButton1: ?*JButton = null,
    textJLabel: ?*JLabel = null,

    fn initFields(this: *Self) void {
        this.closeListenerInterface = null;
        this.jButton1 = null;
        this.textJLabel = null;
    }
    

    pub fn create3(parent: ?*Frame, modal: bool, text: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(parent, modal, text);
        return this;
    }

    pub fn jinit3(this: *Self, parent: ?*Frame, modal: bool, text: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ parent, modal });
        this.initFields();
        _ = this.initComponents();
        _ = Inheritance.call(this, "setText", .{ text });
        Inheritance.bindOverrides(this);
    }
    

    pub fn setText(self: *Self, text: ?*String) void {
        _ = Inheritance.call(self.textJLabel.?, "setText", .{ text });
    }
    

    pub fn addCloseListener(self: *Self, closeListenerInterface: ?*CloseJDialogListenerInterface) void {
        self.closeListenerInterface = closeListenerInterface;
    }
    

    pub fn create1(text: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(text);
        return this;
    }

    pub fn jinit1(this: *Self, text: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        _ = this.initComponents();
        _ = Inheritance.call(this.textJLabel.?, "setText", .{ text });
        Inheritance.bindOverrides(this);
    }
    

    pub fn initComponents(self: *Self) void {
        self.jButton1 = JButton.create();
        self.textJLabel = JLabel.create();
        _ = Inheritance.call(self, "setDefaultCloseOperation", .{ (jclinit_N66331: { Inheritance.clinit(WindowConstants); break :jclinit_N66331 Inheritance.Declaring(WindowConstants, "DISPOSE_ON_CLOSE").DISPOSE_ON_CLOSE; }) });
        _ = Inheritance.call(self.jButton1.?, "setText", .{ String.literal("OK") });
        _ = Inheritance.call(self.jButton1.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        _ = Inheritance.call(self.textJLabel.?, "setText", .{ String.literal("No Text Set") });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ Inheritance.call(self, "getContentPane", .{  }) });
        _ = Inheritance.call(Inheritance.call(self, "getContentPane", .{  }).?, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N66648: { Inheritance.clinit(GroupLayout); break :jclinit_N66648 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(layout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N66739: { Inheritance.clinit(GroupLayout); break :jclinit_N66739 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addGap", .{ 80, 80, 80 }).?, "addComponent", .{ self.jButton1 }) }).?, "addGroup", .{ Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addComponent", .{ self.textJLabel, (jclinit_N66863: { Inheritance.clinit(GroupLayout); break :jclinit_N66863 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 184, @as(i16, std.math.maxInt(i16)) }) }) }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N66962: { Inheritance.clinit(GroupLayout); break :jclinit_N66962 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addGap", .{ 20, 20, 20 }).?, "addComponent", .{ self.textJLabel, (jclinit_N67053: { Inheritance.clinit(GroupLayout); break :jclinit_N67053 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 20, (jclinit_N67073: { Inheritance.clinit(GroupLayout); break :jclinit_N67073 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addGap", .{ 30, 30, 30 }).?, "addComponent", .{ self.jButton1 }) }) });
        _ = Inheritance.call(self, "pack", .{  });
    }
    

    pub fn jButton1ActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = Inheritance.call(self, "setVisible", .{ false });
        if (!Object.isNull(self.closeListenerInterface)) {
            _ = self.closeListenerInterface.?.onClose();
        }
    }
    

    pub fn main(args: []?*String) void {
        _ = args;
        _ = Inheritance.callStatic(EventQueue, "invokeLater", .{ Inheritance.upcast(?*ARunnable, Anonymous2.create()) });
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.gui.dialog.BasicTextJDialog$1";
        base: ActionListener = undefined,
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
            

            pub fn actionPerformed(jself: *Self1, evt: ?*ActionEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "jButton1ActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ARunnable() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.gui.dialog.BasicTextJDialog$2";
        base: ARunnable = undefined,

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn run(self: *Self1) void {
                _ = &self;
                _ = Inheritance.call(Inheritance.callStatic(BasicTextJDialog, "create3", .{ JFrame.create(), true, String.literal("Test") }), "setVisible", .{ true });
            }
    };
};

