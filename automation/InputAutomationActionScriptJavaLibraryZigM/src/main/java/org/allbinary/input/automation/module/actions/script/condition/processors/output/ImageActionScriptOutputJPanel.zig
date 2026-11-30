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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const InputImageType = @import("org/allbinary/input/media/image/InputImageType.zig").InputImageType;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const Insets = @import("java/awt/Insets.zig").Insets;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const AbstractListModel = @import("javax/swing/AbstractListModel.zig").AbstractListModel;
// const BorderFactory = @import("javax/swing/BorderFactory.zig").BorderFactory;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JCheckBox = @import("javax/swing/JCheckBox.zig").JCheckBox;
// const JDialog = @import("javax/swing/JDialog.zig").JDialog;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JList = @import("javax/swing/JList.zig").JList;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JScrollPane = @import("javax/swing/JScrollPane.zig").JScrollPane;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
const DefaultListModel = JPanel.DefaultListModel;
const ImageActionScriptOutputInterface = @import("org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputInterface.zig").ImageActionScriptOutputInterface;
const ImageTypes = @import("org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageTypes.zig").ImageTypes;
const Short = @import("java/lang/Short.zig").Short;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageActionScriptOutputJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    capturedImageActionScriptOutputInterface: ?*ImageActionScriptOutputInterface = null,
    capturedImageActionJButton: ?*JButton = null,
    capturedImageActionJDialog: ?*JDialog = null,
    displayJCheckBox: ?*JCheckBox = null,
    itemTypesJList: ?*JList = null,
    jLabel1: ?*JLabel = null,
    jScrollPane1: ?*JScrollPane = null,
    okJButton: ?*JButton = null,
    saveJCheckBox: ?*JCheckBox = null,
    titleJLabel: ?*JLabel = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        this.capturedImageActionJButton = null;
        this.capturedImageActionJDialog = null;
        this.displayJCheckBox = null;
        this.itemTypesJList = null;
        this.jLabel1 = null;
        this.jScrollPane1 = null;
        this.okJButton = null;
        this.saveJCheckBox = null;
        this.titleJLabel = null;
    }
    

    pub fn create1(capturedImageActionScriptOutputInterface: ?*ImageActionScriptOutputInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(capturedImageActionScriptOutputInterface);
        return this;
    }

    pub fn jinit1(this: *Self, capturedImageActionScriptOutputInterface: ?*ImageActionScriptOutputInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        _ = this.initComponents();
        this.capturedImageActionScriptOutputInterface = capturedImageActionScriptOutputInterface;
        _ = this.set();
        Inheritance.bindOverrides(this);
    }
    

    pub fn set(self: *Self) void {
        _ = self.setImageTypeJlistModel();
        const imageTypes: ?*ImageTypes = Inheritance.upcast(?*ImageTypes, Inheritance.receiver(self.capturedImageActionScriptOutputInterface.?, "getImageTypes").getImageTypes());
        const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, imageTypes.?.getVector());
        const selectedArray: []i32 = array_N66533: { const array_N66533_array = allocator.alloc(i32, @intCast(vector.?.size())) catch unreachable; @memset(array_N66533_array, 0); break :array_N66533 array_N66533_array; };
        const size: i32 = vector.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const imageType: ?*InputImageType = Inheritance.upcast(?*InputImageType, Inheritance.cast(?*InputImageType, Inheritance.call(vector.?, "get", .{ index })));
            selectedArray[@intCast(value_N66711: { const value_N66711_value = index; index += 1; break :value_N66711 value_N66711_value; })] = imageType.?.getIndex();
            }
        }
        _ = Inheritance.call(self.itemTypesJList.?, "setSelectedIndices", .{ selectedArray });
        if (Inheritance.receiver(self.capturedImageActionScriptOutputInterface.?, "isSaved").isSaved()) {
            _ = Inheritance.call(self.saveJCheckBox.?, "setSelected", .{ true });
        }
        if (Inheritance.receiver(self.capturedImageActionScriptOutputInterface.?, "isSaved").isSaved()) {
            _ = Inheritance.call(self.displayJCheckBox.?, "setSelected", .{ true });
        }
        _ = Inheritance.receiver(self.capturedImageActionScriptOutputInterface.?, "log").log();
    }
    

    pub fn update(self: *Self) void {
        const anyType: []?Object = self.itemTypesJList.?.getSelectedValues();
        const imageTypes: ?*ImageTypes = Inheritance.upcast(?*ImageTypes, Inheritance.callStatic(ImageTypes, "valueOf", .{ anyType }));
        _ = Inheritance.call(self.capturedImageActionScriptOutputInterface.?, "setImageTypes", .{ imageTypes });
        if (self.saveJCheckBox.?.isSelected()) {
            _ = Inheritance.call(self.capturedImageActionScriptOutputInterface.?, "setSaved", .{ true });
        } else {
            _ = Inheritance.call(self.capturedImageActionScriptOutputInterface.?, "setSaved", .{ false });
        }
        if (self.displayJCheckBox.?.isSelected()) {
            _ = Inheritance.call(self.capturedImageActionScriptOutputInterface.?, "setDisplay", .{ true });
        } else {
            _ = Inheritance.call(self.capturedImageActionScriptOutputInterface.?, "setDisplay", .{ false });
        }
        _ = Inheritance.receiver(self.capturedImageActionScriptOutputInterface.?, "log").log();
    }
    

    pub fn setImageTypeJlistModel(self: *Self) void {
        const defaultListModel: ?*DefaultListModel = DefaultListModel.create();
        const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, InputImageType.getAllAsVector());
        const size: i32 = vector.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const imageType: ?*InputImageType = Inheritance.upcast(?*InputImageType, Inheritance.cast(?*InputImageType, Inheritance.call(vector.?, "get", .{ index })));
            _ = Inheritance.call(defaultListModel.?, "addElement", .{ imageType.?.getName() });
            }
        }
        _ = Inheritance.call(self.itemTypesJList.?, "setModel", .{ defaultListModel });
    }
    

    pub fn getCapturedImageActionJDialog(self: *Self) ?*JDialog {
        return Inheritance.upcast(?*JDialog, self.capturedImageActionJDialog);
    }
    

    pub fn setCapturedImageActionJDialog(self: *Self, capturedImageActionJDialog: ?*JDialog) void {
        self.capturedImageActionJDialog = capturedImageActionJDialog;
    }
    

    pub fn initComponents(self: *Self) void {
        self.capturedImageActionJDialog = JDialog.create();
        self.titleJLabel = JLabel.create();
        self.okJButton = JButton.create();
        self.saveJCheckBox = JCheckBox.create();
        self.displayJCheckBox = JCheckBox.create();
        self.jScrollPane1 = JScrollPane.create();
        self.itemTypesJList = JList.create();
        self.capturedImageActionJButton = JButton.create();
        self.jLabel1 = JLabel.create();
        _ = Inheritance.call(self.capturedImageActionJDialog.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 250, 250 }) });
        _ = Inheritance.call(self.titleJLabel.?, "setText", .{ String.literal("Image Output Options") });
        _ = Inheritance.call(self.okJButton.?, "setText", .{ String.literal("OK") });
        _ = Inheritance.call(self.okJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        _ = Inheritance.call(self.saveJCheckBox.?, "setText", .{ String.literal("Save To File") });
        _ = Inheritance.call(self.saveJCheckBox.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.saveJCheckBox.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.displayJCheckBox.?, "setText", .{ String.literal("Display") });
        _ = Inheritance.call(self.displayJCheckBox.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.displayJCheckBox.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.displayJCheckBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous2.create(self)) });
        _ = Inheritance.call(self.itemTypesJList.?, "setModel", .{ Inheritance.upcast(?*AbstractListModel, Anonymous3.create(self)) });
        _ = Inheritance.call(self.jScrollPane1.?, "setViewportView", .{ self.itemTypesJList });
        const capturedImageActionJDialogLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.capturedImageActionJDialog.?.getContentPane() });
        _ = Inheritance.call(self.capturedImageActionJDialog.?.getContentPane().?, "setLayout", .{ capturedImageActionJDialogLayout });
        _ = Inheritance.call(capturedImageActionJDialogLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(capturedImageActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N69198: { Inheritance.clinit(GroupLayout); break :jclinit_N69198 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(capturedImageActionJDialogLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(capturedImageActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N69296: { Inheritance.clinit(GroupLayout); break :jclinit_N69296 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(capturedImageActionJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 61, 61, 61 }).?, "addComponent", .{ self.titleJLabel }) }).?, "addGroup", .{ Inheritance.call(Inheritance.receiverOf(capturedImageActionJDialogLayout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(capturedImageActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N69450: { Inheritance.clinit(GroupLayout); break :jclinit_N69450 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(capturedImageActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N69509: { Inheritance.clinit(GroupLayout); break :jclinit_N69509 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.displayJCheckBox }).?, "addComponent", .{ self.saveJCheckBox, (jclinit_N69557: { Inheritance.clinit(GroupLayout); break :jclinit_N69557 GroupLayout.Alignment; }).TRAILING }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(capturedImageActionJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 84, 84, 84 }).?, "addComponent", .{ self.okJButton }) }) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.receiverOf(capturedImageActionJDialogLayout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addComponent", .{ self.jScrollPane1, (jclinit_N69687: { Inheritance.clinit(GroupLayout); break :jclinit_N69687 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 216, @as(i16, std.math.maxInt(i16)) }) }) }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(capturedImageActionJDialogLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(capturedImageActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N69786: { Inheritance.clinit(GroupLayout); break :jclinit_N69786 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(capturedImageActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.titleJLabel }).?, "addGap", .{ 5, 5, 5 }).?, "addComponent", .{ self.jScrollPane1, (jclinit_N69931: { Inheritance.clinit(GroupLayout); break :jclinit_N69931 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 105, @as(i16, std.math.maxInt(i16)) }).?, "addPreferredGap", .{ (jclinit_N69978: { Inheritance.clinit(LayoutStyle); break :jclinit_N69978 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.saveJCheckBox }).?, "addPreferredGap", .{ (jclinit_N70018: { Inheritance.clinit(LayoutStyle); break :jclinit_N70018 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.displayJCheckBox }).?, "addGap", .{ 9, 9, 9 }).?, "addComponent", .{ self.okJButton }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(self, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 100, 0 }) });
        _ = Inheritance.call(self.capturedImageActionJButton.?, "setText", .{ String.literal("Edit") });
        _ = Inheritance.call(self.capturedImageActionJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous4.create(self)) });
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Capture Image:") });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N70412: { Inheritance.clinit(GroupLayout); break :jclinit_N70412 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel1 }).?, "addPreferredGap", .{ (jclinit_N70491: { Inheritance.clinit(LayoutStyle); break :jclinit_N70491 LayoutStyle.ComponentPlacement; }).RELATED, (jclinit_N70508: { Inheritance.clinit(GroupLayout); break :jclinit_N70508 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.capturedImageActionJButton }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N70610: { Inheritance.clinit(GroupLayout); break :jclinit_N70610 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N70669: { Inheritance.clinit(GroupLayout); break :jclinit_N70669 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.capturedImageActionJButton }) }) });
    }
    

    pub fn displayJCheckBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn okJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.update();
        _ = Inheritance.call(self.getCapturedImageActionJDialog().?, "setVisible", .{ false });
    }
    

    pub fn capturedImageActionJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = Inheritance.call(self.getCapturedImageActionJDialog().?, "setVisible", .{ true });
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel$1";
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
                _ = Inheritance.call(self, "okJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel$2";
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
                _ = Inheritance.call(self, "displayJCheckBoxActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new AbstractListModel() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel$3";
        base: AbstractListModel = undefined,
        jouter: ?*Self = null,
        strings: []?*String = &.{},

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            const self = jouter.?;
            _ = &self;
            this.strings = @constCast(&[_]?*String{ Inheritance.upcast(?*String, String.literal("Item 1")), Inheritance.upcast(?*String, String.literal("Item 2")), Inheritance.upcast(?*String, String.literal("Item 3")), Inheritance.upcast(?*String, String.literal("Item 4")), Inheritance.upcast(?*String, String.literal("Item 5")) })[0..];
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn getSize(jself: *Self1) i32 {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = &self;
                return @as(i32, @intCast(jself.strings.len));
            }
            

            pub fn getElementAt(jself: *Self1, i: i32) ?Object {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = &self;
                return Inheritance.upcast(?Object, Inheritance.upcast(?Object, jself.strings[@intCast(i)]));
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel$4";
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
                _ = Inheritance.call(self, "capturedImageActionJButtonActionPerformed", .{ evt });
            }
    };
};

