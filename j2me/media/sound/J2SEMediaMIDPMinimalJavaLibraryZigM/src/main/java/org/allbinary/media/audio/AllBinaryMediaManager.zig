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
// package org.allbinary.media.audio

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BufferedInputStream = @import("java/io/BufferedInputStream.zig").BufferedInputStream;
const ByteArrayInputStream = @import("java/io/ByteArrayInputStream.zig").ByteArrayInputStream;
const IOException = @import("java/io/IOException.zig").IOException;
const InputStream = @import("java/io/InputStream.zig").InputStream;
const Manager = @import("javax/microedition/media/Manager.zig").Manager;
const MediaException = @import("javax/microedition/media/MediaException.zig").MediaException;
const Player = @import("javax/microedition/media/Player.zig").Player;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const AudioContentTypeDataFactory = @import("org/allbinary/audio/AudioContentTypeDataFactory.zig").AudioContentTypeDataFactory;
const ResourceUtil = @import("org/allbinary/data/resource/ResourceUtil.zig").ResourceUtil;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GameFeatureFactory = @import("org/allbinary/game/configuration/feature/GameFeatureFactory.zig").GameFeatureFactory;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const NoPlayer = @import("org/allbinary/media/audio/NoPlayer.zig").NoPlayer;
const PCClipWavPlayer = @import("org/allbinary/media/audio/PCClipWavPlayer.zig").PCClipWavPlayer;
const Sounds = @import("org/allbinary/media/audio/Sounds.zig").Sounds;
const SoundsFactoryInterface = @import("org/allbinary/media/audio/SoundsFactoryInterface.zig").SoundsFactoryInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

//J2SEMediaMIDPMinimalJavaLibrary
pub const AllBinaryMediaManager = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.audio.AllBinaryMediaManager";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    const THIS: ?*String = String.literal("AllBinaryMediaManagerPC");
    const CREATE_PLAYER: ?*String = String.literal("createPlayer");
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn isMuted() bool {
        return false;
    }
    

    pub fn setMuted(aMuted: bool) void {
        _ = aMuted;
    }
    

    pub fn update() bool {
        return true;
    }
    

    // throws Exception
    pub fn init(soundsFactoryInterface: ?*SoundsFactoryInterface) void {
        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        const commonString: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        _ = Inheritance.call(logUtil.?, "putF", .{ Inheritance.fieldPointer(commonString.?, "START").*, AllBinaryMediaManager.THIS, Inheritance.fieldPointer(commonString.?, "INIT").* });
        _ = Inheritance.call(ProgressCanvasFactory.getInstance().?, "addNormalPortion", .{ 50, String.literal("Media Manager") });
        _ = Inheritance.callStatic(Sounds, "create1", .{ soundsFactoryInterface }).init();
    }
    

    // throws Exception
    pub fn shutdown(soundsFactoryInterface: ?*SoundsFactoryInterface) void {
        _ = Inheritance.callStatic(Sounds, "create1", .{ soundsFactoryInterface }).stopAll();
        _ = Inheritance.callStatic(Sounds, "create1", .{ soundsFactoryInterface }).closeAll();
        _ = Inheritance.call(TsUtil.getInstance().?, "gc", .{  });
    }
    

    // throws Exception
    pub fn createPlayer(resource: ?*String) ?*Player {
        if (!Object.isNull(resource) and !Object.isNull((jclinit_N66766: { Inheritance.clinit(Manager); break :jclinit_N66766 Inheritance.Declaring(Manager, "TONE_DEVICE_LOCATOR").TONE_DEVICE_LOCATOR; })) and Inheritance.call(resource.?, "startsWith", .{ (jclinit_N66804: { Inheritance.clinit(Manager); break :jclinit_N66804 Inheritance.Declaring(Manager, "TONE_DEVICE_LOCATOR").TONE_DEVICE_LOCATOR; }) })) {
            return Inheritance.upcast(?*Player, Inheritance.callStatic(AllBinaryMediaManager, "createPlayerFromInputStream", .{ Inheritance.callStatic(ByteArrayInputStream, "create1", .{ Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_BYTE_ARRAY").* }), Inheritance.call(Inheritance.fieldPointer(AudioContentTypeDataFactory.getInstance().?, "MIME_AUDIO_TONE").*.?, "getName", .{  }) }));
        } else if (Inheritance.call(Features.getInstance().?, "isFeature", .{ Inheritance.fieldPointer(GameFeatureFactory.getInstance().?, "SOUND").* })) {
            { // try
                const inputStream: ?*InputStream = Inheritance.upcast(?*InputStream, Inheritance.call(ResourceUtil.getInstance().?, "getResourceAsStream", .{ resource }));
            if (Object.isNull(inputStream)) { // catch (Exception)
                const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance()); _ = logUtil;
                const commonString: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonString;
                return Inheritance.upcast(?*Player, Inheritance.upcast(?*Player, (jclinit_N67260: { Inheritance.clinit(NoPlayer); break :jclinit_N67260 Inheritance.Declaring(NoPlayer, "NO_PLAYER").NO_PLAYER; })));
            }
                const bufferedInputStream: ?*BufferedInputStream = Inheritance.callStatic(BufferedInputStream, "create1", .{ inputStream });
                return Inheritance.upcast(?*Player, Inheritance.callStatic(PCClipWavPlayer, "create1", .{ bufferedInputStream }));
            }
        } else {
            return Inheritance.upcast(?*Player, Inheritance.upcast(?*Player, (jclinit_N66885: { Inheritance.clinit(NoPlayer); break :jclinit_N66885 Inheritance.Declaring(NoPlayer, "NO_PLAYER").NO_PLAYER; })));
        }
    }
    

    // throws IOException, MediaException
    pub fn createPlayerFromInputStream(stream: ?*InputStream, @"type": ?*String) ?*Player {
        _ = stream;
        _ = @"type";
        std.debug.panic("{any}", .{exception: { _ = .{ String.literal("No Impl") }; break :exception error.MediaException; }});
    }
    

    // throws MediaException
    pub fn playTone(frequency: i32, time: i32, volume: i32) void {
        _ = frequency;
        _ = time;
        _ = volume;
        // Java synchronized method
        const javaMonitor = Object.classMonitor(Self).enter();
        defer javaMonitor.exit();
        std.debug.panic("{any}", .{exception: { _ = .{ String.literal("No Impl") }; break :exception error.MediaException; }});
    }
    

    pub fn isInitialized() bool {
        return true;
    }
};

