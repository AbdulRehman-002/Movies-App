import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/core/widgets/button.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class TrailerScreen extends StatefulWidget {
  const TrailerScreen(this.videoId, {super.key});
  final String videoId;

  @override
  State<TrailerScreen> createState() => _TrailerScreenState();
}

class _TrailerScreenState extends State<TrailerScreen> {
  late YoutubePlayerController _youtubePlayerController;
  bool _isLoading = true;

/*  late YoutubePlayerController controller;

  @override
  void initState() {
    function();
    super.initState();
  }

  function() {
    controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(autoPlay: true),
    );

    controller.addListener(() {
      if (controller.value.playerState == PlayerState.ended) {
        Navigator.pop(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          controller.pause();
        }
      },
      child: Scaffold(
        body: Center(
          child: YoutubePlayer(controller: controller),
        ),
      ),
    );
  }*/

  @override
  void initState() {
    super.initState();
    _initializePlayer();
    // assignOrientation();
  }

  void _initializePlayer() {
    setState(() => _isLoading = true);
    _youtubePlayerController = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(autoPlay: true),
    );
    setState(() => _isLoading = false);
  }

  void assignOrientation() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive,
        overlays: SystemUiOverlay.values);
    SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft]);
  }

  void exitFullScreen() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: SystemUiOverlay.values);
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _youtubePlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator.adaptive(),
        ),
      );
    }

    return Scaffold(
      extendBody: false,
      body: SafeArea(
        bottom: true,
        child: Container(
          color: AppColors.blackColor,
          // height: height,
          width: MediaQuery.of(context).size.width,
          // padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              SizedBox(
                height: height * 0.8,
                child: YoutubePlayerBuilder(
                  player: YoutubePlayer(
                    controller: _youtubePlayerController,
                    showVideoProgressIndicator: true,
                    progressColors: ProgressBarColors(
                      playedColor: AppColors.blueColor,
                      handleColor: AppColors.blueColor,
                    ),
                    // onEnded: (metaData) {
                    //   _youtubePlayerController.toggleFullScreenMode();
                    // },
                    // actionsPadding: const EdgeInsets.symmetric(vertical: 60),
                    // bottomActions: [
                    //   const Spacer(),
                    //   MyButton(
                    //     height: 40,
                    //     width: 100,
                    //     onTap: exitFullScreen,
                    //     text: "Done",
                    //   ),
                    //   const Spacer()
                    // ],
                  ),
                  builder: (context, player) {
                    return player;
                  },
                ),
              ),
              // 20.height,
              const Spacer(),
              MyButton(
                height: 40,
                width: 100,
                onTap: exitFullScreen,
                text: "Done",
              ),
              20.height,
            ],
          ),
        ),
      ),
    );
  }
}
