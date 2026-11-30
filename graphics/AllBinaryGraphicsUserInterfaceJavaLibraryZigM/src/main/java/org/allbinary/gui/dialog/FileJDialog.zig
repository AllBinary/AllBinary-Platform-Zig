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
const File = @import("java/io/File.zig").File;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
// const EventQueue = @import("java/awt/EventQueue.zig").EventQueue;
// const Frame = @import("java/awt/Frame.zig").Frame;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const JDialog = @import("javax/swing/JDialog.zig").JDialog;
// const JFileChooser = @import("javax/swing/JFileChooser.zig").JFileChooser;
// const JFrame = @import("javax/swing/JFrame.zig").JFrame;
// const WindowConstants = @import("javax/swing/WindowConstants.zig").WindowConstants;
const org_jdesktop_layout_GroupLayout = @import("org/jdesktop/layout/GroupLayout.zig").GroupLayout;
const FileJDialogListenerInterface = @import("org/allbinary/gui/dialog/FileJDialogListenerInterface.zig").FileJDialogListenerInterface;
const Short = @import("java/lang/Short.zig").Short;

pub const FileJDialog = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gui.dialog.FileJDialog";
    base: JDialog = undefined,
    logUtil: ?*LogUtil = null,
    finishedListenerInterface: ?*FileJDialogListenerInterface = null,
    jFileChooser1: ?*JFileChooser = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.finishedListenerInterface = null;
        this.jFileChooser1 = null;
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
        Inheritance.construct(&this.base, "create", .{  });
        this.initFields();
        _ = this.initComponents();
        _ = Inheritance.call(this.getJFileChooser1().?, "setMultiSelectionEnabled", .{ true });
        Inheritance.bindOverrides(this);
    }
    

    pub fn create2(parent: ?*Frame, modal: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(parent, modal);
        return this;
    }

    pub fn jinit2(this: *Self, parent: ?*Frame, modal: bool) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ parent, modal });
        this.initFields();
        _ = this.initComponents();
        _ = Inheritance.call(this.getJFileChooser1().?, "setMultiSelectionEnabled", .{ true });
        Inheritance.bindOverrides(this);
    }
    

    pub fn addFinishedListener(self: *Self, finishedListenerInterface: ?*FileJDialogListenerInterface) void {
        self.finishedListenerInterface = finishedListenerInterface;
    }
    

    pub fn initComponents(self: *Self) void {
        self.jFileChooser1 = JFileChooser.create();
        _ = Inheritance.call(self, "setDefaultCloseOperation", .{ (jclinit_N66252: { Inheritance.clinit(WindowConstants); break :jclinit_N66252 Inheritance.Declaring(WindowConstants, "DISPOSE_ON_CLOSE").DISPOSE_ON_CLOSE; }) });
        _ = Inheritance.call(self.jFileChooser1.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        const layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ Inheritance.call(self, "getContentPane", .{  }) });
        _ = Inheritance.call(Inheritance.call(self, "getContentPane", .{  }).?, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N66574: { Inheritance.clinit(org); break :jclinit_N66574 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N66618: { Inheritance.clinit(org); break :jclinit_N66618 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").*, Inheritance.receiverOf(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addContainerGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N66697: { Inheritance.clinit(org); break :jclinit_N66697 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }).?, "add", .{ self.jFileChooser1, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N66765: { Inheritance.clinit(org); break :jclinit_N66765 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N66805: { Inheritance.clinit(org); break :jclinit_N66805 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N66845: { Inheritance.clinit(org); break :jclinit_N66845 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N66937: { Inheritance.clinit(org); break :jclinit_N66937 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "add", .{ self.jFileChooser1, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N67029: { Inheritance.clinit(org); break :jclinit_N67029 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, 357, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N67073: { Inheritance.clinit(org); break :jclinit_N67073 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addContainerGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N67117: { Inheritance.clinit(org); break :jclinit_N67117 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(self, "pack", .{  });
    }
    

    pub fn jFileChooser1ActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Starting Action Command: "), evt.?.getActionCommand()), self, String.literal("ActionPerformed") });
        const files: []?*File = Inheritance.receiverOf(self.getJFileChooser1().?, "getSelectedFiles").getSelectedFiles();
        if (Object.same(evt.?.getActionCommand(), Inheritance.fieldPointer(self.getJFileChooser1().?, "CANCEL_SELECTION").*)) {
            _ = Inheritance.call(self, "setVisible", .{ false });
        }
        if (Object.same(evt.?.getActionCommand(), Inheritance.fieldPointer(self.getJFileChooser1().?, "APPROVE_SELECTION").*)) {
            if (!Object.isNull(files) and @as(i32, @intCast(files.len)) > 0) {
                _ = Inheritance.call(self.finishedListenerInterface.?, "onFiles", .{ files });
            }
        }
    }
    

    pub fn main(args: []?*String) void {
        _ = args;
        _ = Inheritance.callStatic(EventQueue, "invokeLater", .{ Inheritance.upcast(?*ARunnable, Anonymous2.create()) });
    }
    

    pub fn getJFileChooser1(self: *Self) ?*JFileChooser {
        return Inheritance.upcast(?*JFileChooser, self.jFileChooser1);
    }
    

    pub fn setJFileChooser1(self: *Self, jFileChooser1: ?*JFileChooser) void {
        self.jFileChooser1 = jFileChooser1;
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.gui.dialog.FileJDialog$1";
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
                _ = Inheritance.call(self, "jFileChooser1ActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ARunnable() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.gui.dialog.FileJDialog$2";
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
                _ = Inheritance.call(Inheritance.callStatic(FileJDialog, "create2", .{ JFrame.create(), true }), "setVisible", .{ true });
            }
    };
};

