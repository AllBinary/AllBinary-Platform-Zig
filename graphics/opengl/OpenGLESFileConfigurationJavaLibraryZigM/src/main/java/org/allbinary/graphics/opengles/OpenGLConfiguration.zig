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
// package org.allbinary.graphics.opengles

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Closeable = @import("java/io/Closeable.zig").Closeable;
const DataInputStream = @import("java/io/DataInputStream.zig").DataInputStream;
const InputStream = @import("java/io/InputStream.zig").InputStream;
const OutputStream = @import("java/io/OutputStream.zig").OutputStream;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const AbDataOutputStream = @import("org/allbinary/logic/io/AbDataOutputStream.zig").AbDataOutputStream;
const FileStreamFactory = @import("org/allbinary/logic/io/FileStreamFactory.zig").FileStreamFactory;
const StreamUtil = @import("org/allbinary/logic/io/StreamUtil.zig").StreamUtil;
const FileFactory = @import("org/allbinary/logic/io/file/FileFactory.zig").FileFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const PreLogUtil = @import("org/allbinary/logic/communication/log/PreLogUtil.zig").PreLogUtil;
const ChangedGameFeatureListener = @import("org/allbinary/game/configuration/event/ChangedGameFeatureListener.zig").ChangedGameFeatureListener;
const Feature = @import("org/allbinary/game/configuration/feature/Feature.zig").Feature;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const MainFeatureFactory = @import("org/allbinary/game/configuration/feature/MainFeatureFactory.zig").MainFeatureFactory;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const NullCloseable = @import("org/allbinary/logic/io/NullCloseable.zig").NullCloseable;
const OpenGLFeature = @import("org/allbinary/graphics/opengles/OpenGLFeature.zig").OpenGLFeature;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const OpenGLConfiguration = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.opengles.OpenGLConfiguration";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    FILE: ?*String = null,
    commonStrings: ?*CommonStrings = null,
    tsUtil: ?*TsUtil = null,
    opengl: bool = false,
    @"type": ?*OpenGLFeature = null,
    imageColor: ?*OpenGLFeature = null,
    color: ?*OpenGLFeature = null,
    versionSelector: ?*OpenGLFeature = null,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.FILE = String.literal("OpenGLConfiguration.dat");
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
        this.opengl = false;
        this.@"type" = Inheritance.upcast(?*OpenGLFeature, Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL_AS_GAME_THREAD").*);
        this.imageColor = Inheritance.upcast(?*OpenGLFeature, Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "IMAGE_COLOR_DEPTH_4444").*);
        this.color = Inheritance.upcast(?*OpenGLFeature, Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "IMAGE_COLOR_DEPTH_4444").*);
        this.versionSelector = Inheritance.upcast(?*OpenGLFeature, Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL_AUTO_SELECT").*);
    }
    

    pub fn getInstance() ?*OpenGLConfiguration {
        Self.jclinit();
        if (Object.same(OpenGLConfiguration.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            OpenGLConfiguration.instance = Inheritance.upcast(@TypeOf(OpenGLConfiguration.instance), OpenGLConfiguration.create());
        }
        return Inheritance.upcast(?*OpenGLConfiguration, Inheritance.upcast(?*OpenGLConfiguration, Inheritance.cast(?*OpenGLConfiguration, OpenGLConfiguration.instance)));
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
        { // try
            if (Inheritance.call(FileFactory.getInstance().?, "isFile", .{ this.FILE })) {
                _ = Inheritance.call(this, "read", .{  });
            } else {
                _ = Inheritance.call(this, "write", .{  });
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(this.commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").*, e });
    }
    

    // throws Exception
    pub fn read(self: *Self) void {
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, OpenGLFeatureFactory.getInstance());
        const fileInputStreamFactory: ?*FileStreamFactory = Inheritance.upcast(?*FileStreamFactory, FileStreamFactory.getInstance());
        const fileInputStream: ?*InputStream = Inheritance.upcast(?*InputStream, Inheritance.call(fileInputStreamFactory.?, "getFileInputStreamInstance", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, self.FILE }));
        const dataInputStream: ?*DataInputStream = Inheritance.callStatic(DataInputStream, "create1", .{ fileInputStream });
        const openGLValue: i32 = Inheritance.call(dataInputStream.?, "readInt", .{  });
        if (openGLValue == 0) {
            _ = Inheritance.call(self, "setOpenGL", .{ false });
        } else if (openGLValue == 1) {
            _ = Inheritance.call(self, "setOpenGL", .{ true });
        } else {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("Invalid OpenGL Setting"))}); return; }
        }
        const version: ?*String = Inheritance.upcast(?*String, Inheritance.call(dataInputStream.?, "readUTF", .{  }));
        if (Inheritance.call(self.tsUtil.?, "compareTo", .{ version, Inheritance.call(Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_AUTO_SELECT").*.?, "getName", .{  }) }) == 0) {
            _ = Inheritance.call(self, "setVersionSelector", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_AUTO_SELECT").* });
        } else if (Inheritance.call(self.tsUtil.?, "compareTo", .{ version, Inheritance.call(Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_MINIMUM").*.?, "getName", .{  }) }) == 0) {
            _ = Inheritance.call(self, "setVersionSelector", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_MINIMUM").* });
        } else {
            std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("OpenGLConfiguration: Error reading version selector: "), version) }; break :exception error.Exception; }});
        }
        const @"type": ?*String = Inheritance.upcast(?*String, Inheritance.call(dataInputStream.?, "readUTF", .{  }));
        if (Inheritance.call(self.tsUtil.?, "compareTo", .{ @"type", Inheritance.call(Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_AS_GAME_THREAD").*.?, "getName", .{  }) }) == 0) {
            _ = Inheritance.call(self, "setType", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_AS_GAME_THREAD").* });
        } else if (Inheritance.call(self.tsUtil.?, "compareTo", .{ @"type", Inheritance.call(Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS").*.?, "getName", .{  }) }) == 0) {
            _ = Inheritance.call(self, "setType", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS").* });
        } else {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("OpenGLConfiguration: Error reading image color"))}); return; }
        }
        const imageColor: ?*String = Inheritance.upcast(?*String, Inheritance.call(dataInputStream.?, "readUTF", .{  }));
        if (Inheritance.call(self.tsUtil.?, "compareTo", .{ imageColor, Inheritance.call(Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_4444").*.?, "getName", .{  }) }) == 0) {
            _ = Inheritance.call(self, "setImageColor", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_4444").* });
        } else if (Inheritance.call(self.tsUtil.?, "compareTo", .{ imageColor, Inheritance.call(Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_4444").*.?, "getName", .{  }) }) == 0) {
            _ = Inheritance.call(self, "setImageColor", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_4444").* });
        } else if (Inheritance.call(self.tsUtil.?, "compareTo", .{ imageColor, Inheritance.call(Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_4444").*.?, "getName", .{  }) }) == 0) {
            _ = Inheritance.call(self, "setImageColor", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_4444").* });
        } else {
            std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("OpenGLConfiguration: Error reading image color: "), imageColor) }; break :exception error.Exception; }});
        }
        const color: ?*String = Inheritance.upcast(?*String, Inheritance.call(dataInputStream.?, "readUTF", .{  }));
        if (Inheritance.call(self.tsUtil.?, "compareTo", .{ color, Inheritance.call(Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_4444").*.?, "getName", .{  }) }) == 0) {
            _ = Inheritance.call(self, "setColor", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_4444").* });
        } else if (Inheritance.call(self.tsUtil.?, "compareTo", .{ color, Inheritance.call(Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_565").*.?, "getName", .{  }) }) == 0) {
            _ = Inheritance.call(self, "setColor", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_565").* });
        } else if (Inheritance.call(self.tsUtil.?, "compareTo", .{ color, Inheritance.call(Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_8888").*.?, "getName", .{  }) }) == 0) {
            _ = Inheritance.call(self, "setColor", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_8888").* });
        } else {
            std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("OpenGLConfiguration: Error reading color: "), color) }; break :exception error.Exception; }});
        }
        _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.plus(String.literal("Read Configuration: "), Object.toString(Object.of(self))), self, String.literal("read") });
    }
    

    // throws Exception
    pub fn write(self: *Self) void {
        var closeable: ?*Closeable = Inheritance.upcast(?*Closeable, (jclinit_N69007: { Inheritance.clinit(NullCloseable); break :jclinit_N69007 Inheritance.Declaring(NullCloseable, "NULL_CLOSEABLE").NULL_CLOSEABLE; }));
        { // try
            _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.plus(String.literal("Write Configuration: "), Object.toString(Object.of(self))), self, String.literal("write") });
            const fileInputStreamFactory: ?*FileStreamFactory = Inheritance.upcast(?*FileStreamFactory, FileStreamFactory.getInstance());
            const fileOutputStream: ?*OutputStream = Inheritance.upcast(?*OutputStream, Inheritance.call(fileInputStreamFactory.?, "getFileOutputStreamInstance", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, self.FILE }));
            const dataOutputStream: ?*AbDataOutputStream = Inheritance.callStatic(AbDataOutputStream, "create1", .{ fileOutputStream });
            closeable = Inheritance.upcast(@TypeOf(closeable), dataOutputStream);
            if (Inheritance.call(self, "isOpenGL", .{  })) {
                _ = Inheritance.call(dataOutputStream.?, "writeInt", .{ 1 });
            } else {
                _ = Inheritance.call(dataOutputStream.?, "writeInt", .{ 0 });
            }
            _ = Inheritance.call(dataOutputStream.?, "writeUTF", .{ Inheritance.call(Inheritance.call(self, "getVersionSelector", .{  }).?, "getName", .{  }) });
            _ = Inheritance.call(dataOutputStream.?, "writeUTF", .{ Inheritance.call(Inheritance.call(self, "getType", .{  }).?, "getName", .{  }) });
            _ = Inheritance.call(dataOutputStream.?, "writeUTF", .{ Inheritance.call(Inheritance.call(self, "getImageColor", .{  }).?, "getName", .{  }) });
            _ = Inheritance.call(dataOutputStream.?, "writeUTF", .{ Inheritance.call(Inheritance.call(self, "getColor", .{  }).?, "getName", .{  }) });
            _ = Inheritance.call(dataOutputStream.?, "flush", .{  });
        }
        // catch (Exception e):
//             std.debug.panic("{any}", .{e});
        { // finally
            _ = Inheritance.call(StreamUtil.getInstance().?, "close", .{ closeable });
        }
    }
    

    // throws Exception
    pub fn init(self: *Self) void {
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        if (Inheritance.call(ChangedGameFeatureListener.getInstance().?, "isChangedFeature", .{ Inheritance.fieldPointer(MainFeatureFactory.getInstance().?, "STATIC").* })) {
            const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, OpenGLFeatureFactory.getInstance());
            if (Inheritance.call(self, "isOpenGL", .{  })) {
                if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_2D").* }) or Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_3D").* }) or Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_2D_AND_3D").* })) {
                    if (!Inheritance.call(features.?, "isDefault", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL").* })) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Turning on OpenGL as Default"), self, Inheritance.fieldPointer(self.commonStrings.?, "INIT").* });
                        _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL").* });
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Using OpenGL Type Feature: "), Inheritance.call(self, "getType", .{  })), self, Inheritance.fieldPointer(self.commonStrings.?, "INIT").* });
                        _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.call(self, "getType", .{  }) });
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Using OpenGL ImageColor Feature: "), Inheritance.call(self, "getImageColor", .{  })), self, Inheritance.fieldPointer(self.commonStrings.?, "INIT").* });
                        _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.call(self, "getImageColor", .{  }) });
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Using OpenGL Color Feature: "), Inheritance.call(self, "getColor", .{  })), self, Inheritance.fieldPointer(self.commonStrings.?, "INIT").* });
                        _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.call(self, "getColor", .{  }) });
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Using OpenGL Version Selector Feature: "), Inheritance.call(self, "getVersionSelector", .{  })), self, Inheritance.fieldPointer(self.commonStrings.?, "INIT").* });
                        _ = Inheritance.call(features.?, "addDefault", .{ Inheritance.call(self, "getVersionSelector", .{  }) });
                    }
                } else {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)"), self, Inheritance.fieldPointer(self.commonStrings.?, "INIT").* });
                }
            } else {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("OpenGL is Off"), self, Inheritance.fieldPointer(self.commonStrings.?, "INIT").* });
            }
        } else {
            if (Inheritance.call(self, "isOpenGL", .{  }) and !Inheritance.call(features.?, "isDefault", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL").* })) {
                _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.literal("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)"), self, Inheritance.fieldPointer(self.commonStrings.?, "INIT").* });
            }
        }
        _ = Inheritance.callStatic(PreLogUtil, "put", .{ Object.toString(Object.of(self)), self, Inheritance.fieldPointer(self.commonStrings.?, "INIT").* });
    }
    

    // throws Exception
    pub fn update(self: *Self, gameFeature: ?*Feature, colorLocked: bool) void {
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, OpenGLFeatureFactory.getInstance());
        var modified: bool = false;
        if (Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL").*)) {
            if (Inheritance.call(features.?, "isFeature", .{ gameFeature })) {
                if (!Inheritance.call(self, "isOpenGL", .{  })) {
                    _ = Inheritance.call(self, "setOpenGL", .{ true });
                    modified = true;
                }
            } else {
                if (Inheritance.call(self, "isOpenGL", .{  })) {
                    _ = Inheritance.call(self, "setOpenGL", .{ false });
                    modified = true;
                }
            }
        }
        if (Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS").*) or Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_AS_GAME_THREAD").*)) {
            if (Inheritance.call(features.?, "isFeature", .{ gameFeature })) {
                if (!Object.same(gameFeature, Inheritance.call(self, "getType", .{  }))) {
                    _ = Inheritance.call(self, "setType", .{ Inheritance.cast(?*OpenGLFeature, gameFeature) });
                    modified = true;
                }
            }
        }
        if (Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_4444").*) or Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_565").*) or Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_8888").*)) {
            if (Inheritance.call(features.?, "isFeature", .{ gameFeature })) {
                if (!Object.same(Inheritance.call(self, "getImageColor", .{  }), gameFeature)) {
                    _ = Inheritance.call(self, "setImageColor", .{ Inheritance.cast(?*OpenGLFeature, gameFeature) });
                    if (colorLocked) {
                        if (Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_4444").*)) {
                            _ = Inheritance.call(self, "setColor", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_4444").* });
                        } else if (Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_565").*)) {
                            _ = Inheritance.call(self, "setColor", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_565").* });
                        } else if (Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "IMAGE_COLOR_DEPTH_8888").*)) {
                            _ = Inheritance.call(self, "setColor", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_8888").* });
                        }
                    }
                    modified = true;
                }
            }
        }
        if (Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_4444").*) or Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_565").*) or Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_COLOR_DEPTH_8888").*)) {
            if (Inheritance.call(features.?, "isFeature", .{ gameFeature })) {
                if (!Object.same(Inheritance.call(self, "getColor", .{  }), gameFeature)) {
                    _ = Inheritance.call(self, "setColor", .{ Inheritance.cast(?*OpenGLFeature, gameFeature) });
                    modified = true;
                }
            }
        }
        if (Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_AUTO_SELECT").*) or Object.same(gameFeature, Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_MINIMUM").*)) {
            if (Inheritance.call(features.?, "isFeature", .{ gameFeature })) {
                _ = Inheritance.call(self, "setVersionSelector", .{ Inheritance.cast(?*OpenGLFeature, gameFeature) });
            }
            modified = true;
        }
        if (modified) {
            _ = Inheritance.call(self, "write", .{  });
        }
    }
    

    pub fn setOpenGL(self: *Self, opengl: bool) void {
        self.opengl = opengl;
    }
    

    pub fn isOpenGL(self: *Self) bool {
        return self.opengl;
    }
    

    pub fn setImageColor(self: *Self, imageColor: ?*OpenGLFeature) void {
        self.imageColor = imageColor;
    }
    

    pub fn getImageColor(self: *Self) ?*OpenGLFeature {
        return Inheritance.upcast(?*OpenGLFeature, self.imageColor);
    }
    

    pub fn setColor(self: *Self, color: ?*OpenGLFeature) void {
        self.color = color;
    }
    

    pub fn getColor(self: *Self) ?*OpenGLFeature {
        return Inheritance.upcast(?*OpenGLFeature, self.color);
    }
    

    pub fn setVersionSelector(self: *Self, versionSelector: ?*OpenGLFeature) void {
        self.versionSelector = versionSelector;
    }
    

    pub fn getVersionSelector(self: *Self) ?*OpenGLFeature {
        return Inheritance.upcast(?*OpenGLFeature, self.versionSelector);
    }
    

    pub fn setType(self: *Self, @"type": ?*OpenGLFeature) void {
        self.@"type" = @"type";
    }
    

    pub fn getType(self: *Self) ?*OpenGLFeature {
        return Inheritance.upcast(?*OpenGLFeature, self.@"type");
    }
    

    pub fn toString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" isOpenGL: ") });
        _ = Inheritance.call(stringBuffer.?, "appendboolean", .{ Inheritance.call(self, "isOpenGL", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" VersionSelector: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(stringUtil.?, "toString", .{ Inheritance.call(self, "getVersionSelector", .{  }) }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Type: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(stringUtil.?, "toString", .{ Inheritance.call(self, "getType", .{  }) }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Image Color: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(stringUtil.?, "toString", .{ Inheritance.call(self, "getImageColor", .{  }) }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Color: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(stringUtil.?, "toString", .{ Inheritance.call(self, "getColor", .{  }) }) });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

