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
// package org.allbinary.input.automation.module.configuration

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const File = @import("java/io/File.zig").File;
const FileInputStream = @import("java/io/FileInputStream.zig").FileInputStream;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const List = @import("java/util/List.zig").List;
const DomDocumentHelper = @import("org/allbinary/data/tree/dom/document/DomDocumentHelper.zig").DomDocumentHelper;
const InputAutomationModuleData = @import("org/allbinary/input/automation/module/InputAutomationModuleData.zig").InputAutomationModuleData;
const NewInputAutomationModulesData = @import("org/allbinary/input/automation/module/NewInputAutomationModulesData.zig").NewInputAutomationModulesData;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const NodeList = @import("org/w3c/dom/NodeList.zig").NodeList;
const InputAutomationModuleConfiguration = @import("org/allbinary/input/automation/module/configuration/InputAutomationModuleConfiguration.zig").InputAutomationModuleConfiguration;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const InputAutomationModuleConfigurations = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations";
    logUtil: ?*LogUtil = null,
    hashMap: ?*HashMap = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.hashMap = null;
    }
    

    pub fn create2__AbeClientInformationInterface_File(abeClientInformation: ?*AbeClientInformationInterface, file: ?*File) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2__AbeClientInformationInterface_File(abeClientInformation, file);
        return this;
    }

    pub fn jinit2__AbeClientInformationInterface_File(this: *Self, abeClientInformation: ?*AbeClientInformationInterface, file: ?*File) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this, "setHashMap", .{ HashMap.create() });
        const bytes: []i8 = array_N66069: { const array_N66069_array = allocator.alloc(i8, @intCast(100000)) catch unreachable; @memset(array_N66069_array, 0); break :array_N66069 array_N66069_array; };
        const idFile: ?*FileInputStream = Inheritance.callStatic(FileInputStream, "create1", .{ file });
        const length: i32 = Inheritance.call(idFile.?, "read", .{ bytes }); _ = length;
        const data: ?*String = Inheritance.callStatic(String, "create1", .{ bytes });
        const endIndex: i32 = Inheritance.call(data.?, "lastIndexOf", .{ '>' });
        const document: ?*Document = Inheritance.upcast(?*Document, Inheritance.callStatic(DomDocumentHelper, "create_Method", .{ data.?.substring2(0, endIndex + 1) }));
        const nodeList: ?*NodeList = Inheritance.upcast(?*NodeList, Inheritance.call(document.?, "getElementsByTagName", .{ (jclinit_N66457: { Inheritance.clinit(NewInputAutomationModulesData); break :jclinit_N66457 Inheritance.Declaring(NewInputAutomationModulesData, "NAME").NAME; }) }));
        if (Inheritance.arithmetic(.greater, nodeList.?.getLength(), 0)) {
            const nameNodeList: ?*NodeList = Inheritance.upcast(?*NodeList, Inheritance.call(document.?, "getElementsByTagName", .{ (jclinit_N66559: { Inheritance.clinit(InputAutomationModuleData); break :jclinit_N66559 Inheritance.Declaring(InputAutomationModuleData, "NAME").NAME; }) }));
            _ = Inheritance.call(this.logUtil.?, "putF", .{ String.plus(String.literal("Number Of Module(s) Specified: "), nameNodeList.?.getLength()), this, String.literal("Contructor") });
            {
                var index: i32 = 0;
                while (Inheritance.arithmetic(.less, index, nameNodeList.?.getLength())) : (index += 1) {
                const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(nameNodeList.?, "item", .{ index }));
                _ = Inheritance.call(this, "add", .{ Inheritance.callStatic(InputAutomationModuleConfiguration, "create2", .{ abeClientInformation, node }) });
                }
            }
        }
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create2__AbeClientInformationInterface_Document(abeClientInformation: ?*AbeClientInformationInterface, document: ?*Document) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2__AbeClientInformationInterface_Document(abeClientInformation, document);
        return this;
    }

    pub fn jinit2__AbeClientInformationInterface_Document(this: *Self, abeClientInformation: ?*AbeClientInformationInterface, document: ?*Document) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this, "setHashMap", .{ HashMap.create() });
        const nameNodeList: ?*NodeList = Inheritance.upcast(?*NodeList, Inheritance.call(document.?, "getElementsByTagName", .{ (jclinit_N66995: { Inheritance.clinit(InputAutomationModuleData); break :jclinit_N66995 Inheritance.Declaring(InputAutomationModuleData, "NAME").NAME; }) }));
        _ = Inheritance.call(this.logUtil.?, "putF", .{ String.plus(String.literal("Number Of Module(s) Specified: "), nameNodeList.?.getLength()), this, String.literal("Contructor") });
        {
            var index: i32 = 0;
            while (Inheritance.arithmetic(.less, index, nameNodeList.?.getLength())) : (index += 1) {
            const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(nameNodeList.?, "item", .{ index }));
            _ = Inheritance.call(this, "add", .{ Inheritance.callStatic(InputAutomationModuleConfiguration, "create2", .{ abeClientInformation, node }) });
            }
        }
    }
    

    pub fn create1(inputAutomationModuleConfigurationList: ?*List) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(inputAutomationModuleConfigurationList);
        return this;
    }

    pub fn jinit1(this: *Self, inputAutomationModuleConfigurationList: ?*List) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this, "setHashMap", .{ HashMap.create() });
        const size: i32 = Inheritance.receiver(inputAutomationModuleConfigurationList.?, "size").size();
        var inputAutomationModuleConfiguration: ?*InputAutomationModuleConfiguration = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            inputAutomationModuleConfiguration = Inheritance.upcast(@TypeOf(inputAutomationModuleConfiguration), Inheritance.call(inputAutomationModuleConfigurationList.?, "get", .{ index }));
            _ = Inheritance.call(this, "add", .{ inputAutomationModuleConfiguration });
            }
        }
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
        this.initFields();
        _ = Inheritance.call(this, "setHashMap", .{ HashMap.create() });
    }
    

    pub fn add(self: *Self, inputAutomationModuleConfiguration: ?*InputAutomationModuleConfiguration) void {
        _ = Inheritance.call(self.getHashMap().?, "put", .{ inputAutomationModuleConfiguration.?.getClassName(), inputAutomationModuleConfiguration });
    }
    

    pub fn remove(self: *Self, inputAutomationModuleConfiguration: ?*InputAutomationModuleConfiguration) void {
        _ = Inheritance.call(self.getHashMap().?, "remove", .{ inputAutomationModuleConfiguration.?.getClassName() });
    }
    

    pub fn getHashMap(self: *Self) ?*HashMap {
        return Inheritance.upcast(?*HashMap, self.hashMap);
    }
    

    pub fn setHashMap(self: *Self, hashMap: ?*HashMap) void {
        self.hashMap = hashMap;
    }
};

