import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';

const String appId =
    "25b65da522f4496d84a0970899c6b8de"; //0e636858ea884ec093ff670cf74e95eb
const String channelName = "videocallapp";
const String token =
    "007eJxTYNhaynd5c8hp2/hVsxa859b+N7d/SbWhbfjtSlkW9y/ePz8rMBiZJpmZpiSaGhmlmZhYmqVYmCQaWJobWFhaJpslWaSkShXPyWgIZGSY+qCclZEBAkF8HoayzJTU/OTEnJzEggIGBgCTMiNY";

class VideoCallScreen extends StatefulWidget {
  const VideoCallScreen({super.key});

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  late RtcEngine _engine;
  int? _remoteUid;
  bool _localUserJoined = false;
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    initAgora();
  }

  Future<void> initAgora() async {
    _engine = createAgoraRtcEngine();
    await _engine.initialize(const RtcEngineContext(appId: appId));

    _engine.registerEventHandler(
      RtcEngineEventHandler(
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
          setState(() => _localUserJoined = true);
        },
        onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
          setState(() => _remoteUid = remoteUid);
        },
        onUserOffline: (
          RtcConnection connection,
          int remoteUid,
          UserOfflineReasonType reason,
        ) {
          setState(() => _remoteUid = null);
        },
      ),
    );

    await _engine.enableVideo();
    await _engine.startPreview();

    await _engine.joinChannel(
      token: token,
      channelId: channelName,
      uid: 0,
      options: const ChannelMediaOptions(),
    );
  }

  @override
  void dispose() {
    _engine.leaveChannel();
    _engine.release();
    super.dispose();
  }

  Widget _renderLocalPreview() {
    if (_localUserJoined) {
      return AgoraVideoView(
        controller: VideoViewController(
          rtcEngine: _engine,
          canvas: const VideoCanvas(uid: 0),
        ),
      );
    } else {
      return const Center(child: CircularProgressIndicator());
    }
  }

  Widget _renderRemoteVideo() {
    if (_remoteUid != null) {
      return AgoraVideoView(
        controller: VideoViewController.remote(
          rtcEngine: _engine,
          canvas: VideoCanvas(uid: _remoteUid),
          connection: const RtcConnection(channelId: channelName),
        ),
      );
    } else {
      return const Center(child: Text("Waiting for remote user..."));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          _remoteUid != null ? _renderRemoteVideo() : _renderLocalPreview(),
          Positioned(
            top: 40,
            right: 20,
            width: 140,
            height: 210,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: _renderLocalPreview(),
            ),
          ),
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildControlButton(
                  icon: _isMuted ? Icons.mic_off : Icons.mic,
                  color: Colors.white,
                  onPressed: () {
                    setState(() {
                      _isMuted = !_isMuted;
                    });
                    _engine.muteLocalAudioStream(_isMuted);
                  },
                ),
                _buildControlButton(
                  icon: Icons.call_end,
                  color: Colors.red,
                  onPressed: () => Navigator.pop(context),
                ),
                _buildControlButton(
                  icon: Icons.cameraswitch,
                  color: Colors.white,
                  onPressed: () => _engine.switchCamera(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return CircleAvatar(
      radius: 28,
      backgroundColor: Colors.black54,
      child: IconButton(icon: Icon(icon, color: color), onPressed: onPressed),
    );
  }
}

// import 'package:agora_uikit/agora_uikit.dart';
// import 'package:flutter/material.dart';
//
// class VideoCallScreen extends StatefulWidget {
//   const VideoCallScreen({super.key});
//
//   @override
//   State<VideoCallScreen> createState() => _VideoCallScreenState();
// }
//
// class _VideoCallScreenState extends State<VideoCallScreen> {
//   // TODO: Replace with your Agora App ID, Token, and Channel Name
//   final String appId = "0e636858ea884ec093ff670cf74e95eb";
//   final String token =
//       "007eJxTYDhyvvj1UVfWdNGctVNi5n0+EOoW8s3hREzuHn7J7Ypntv1QYDBINTM2szC1SE20sDBJTTawNE5LMzM3SE4zN0m1NE1NerJ9ZkZDICMDx3FVRkYGCATxuRjC84tyUhwLCsKcGRgAhFUi5g==";
//   final String channelName = "WorldAppVC";
//
//   late AgoraClient client;
//
//   @override
//   void initState() {
//     super.initState();
//     client = AgoraClient(
//       agoraConnectionData: AgoraConnectionData(
//         appId: appId,
//         channelName: channelName,
//         tempToken: token,
//       ),
//       enabledPermission: [Permission.camera, Permission.microphone],
//     );
//     initAgora();
//   }
//
//   void initAgora() async {
//     await client.initialize();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Stack(
//           children: [
//             AgoraVideoViewer(
//               client: client,
//               layoutType: Layout.floating,
//               enableHostControls: true,
//             ),
//             AgoraVideoButtons(client: client, addScreenSharing: false),
//           ],
//         ),
//       ),
//     );
//   }
// }
