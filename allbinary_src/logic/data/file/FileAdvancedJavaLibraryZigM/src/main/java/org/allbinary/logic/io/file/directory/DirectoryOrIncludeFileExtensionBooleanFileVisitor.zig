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
// package org.allbinary.logic.io.file.directory

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AbFile = @import("org/allbinary/logic/io/file/AbFile.zig").AbFile;
const IncludeFileExtensionsBooleanFileVisitor = @import("org/allbinary/logic/io/file/visitor/IncludeFileExtensionsBooleanFileVisitor.zig").IncludeFileExtensionsBooleanFileVisitor;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const Boolean = @import("java/lang/Boolean.zig").Boolean;

pub const DirectoryOrIncludeFileExtensionBooleanFileVisitor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor";
    base: IncludeFileExtensionsBooleanFileVisitor = undefined,
    includesString: ?*String = null,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(filterStringBasicArrayList: ?*BasicArrayList) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(filterStringBasicArrayList);
        return this;
    }

    pub fn jinit1(this: *Self, filterStringBasicArrayList: ?*BasicArrayList) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ filterStringBasicArrayList });
        this.initFields();
        this.includesString = null;
        Inheritance.bindOverrides(this);
    }
    

    pub fn create2(filterStringBasicArrayList: ?*BasicArrayList, includesString: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(filterStringBasicArrayList, includesString);
        return this;
    }

    pub fn jinit2(this: *Self, filterStringBasicArrayList: ?*BasicArrayList, includesString: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ filterStringBasicArrayList });
        this.initFields();
        this.includesString = includesString;
        Inheritance.bindOverrides(this);
    }
    

    pub fn visit(self: *Self, file: ?*AbFile) ?*Boolean {
        if (file.?.isDirectory()) {
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N65978: { Inheritance.clinit(Boolean); break :jclinit_N65978 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        if (Object.isNull(self.includesString) or Inheritance.arithmetic(.greater_equal, Inheritance.call(file.?.getAbsolutePath().?, "indexOf", .{ self.includesString }), 0)) {
            return Inheritance.upcast(?*Boolean, Inheritance.callSuper(&self.base, "visit", .{ file }));
        } else {
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66080: { Inheritance.clinit(Boolean); break :jclinit_N66080 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
        }
    }
};

