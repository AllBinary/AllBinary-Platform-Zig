// Generated Code Do Not Modify
// package org.allbinary.logic.control.crypt.file

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const InputStream = @import("java/io/InputStream.zig").InputStream;
const AbPath = @import("org/allbinary/logic/io/path/AbPath.zig").AbPath;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CryptFileReader = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.control.crypt.file.CryptFileReader";
    

    pub fn create2(decryptedExtension: ?*String, encryptedExtension: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(decryptedExtension, encryptedExtension);
        return this;
    }

    pub fn jinit2(this: *Self, decryptedExtension: ?*String, encryptedExtension: ?*String) void {
        _ = &this;
        _ = decryptedExtension;
        _ = encryptedExtension;
    }
    

    // throws Exception
    pub fn get(self: *Self, fileAbPath: ?*AbPath) ?*String {
        _ = fileAbPath;
        _ = &self;
        return null;
    }
    

    // throws Exception
    pub fn getInputStream(self: *Self, fileAbPath: ?*AbPath) ?*InputStream {
        _ = fileAbPath;
        _ = &self;
        return null;
    }
};

