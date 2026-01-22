import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/core/widgets/button.dart';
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

  late YoutubePlayerController controller;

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
    return WillPopScope(
      onWillPop: () async {
        controller.pause();
        return true;
      },
      child: Scaffold(body: YoutubePlayer(controller: controller)),
    );
  }

  /*@override
  void initState() {
    super.initState();
    _initializePlayer();
    // _setOrientation();
  }

  void _initializePlayer() {
    setState(() => _isLoading = true);
    _youtubePlayerController = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
      ),
    );
    setState(() => _isLoading = false);
  }

  void _setOrientation() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive,
        overlays: SystemUiOverlay.values);
    SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft]);
  }

  void _onExitFullScreen() {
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
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator.adaptive(),
        ),
      );
    }

    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: YoutubePlayerBuilder(
        player: YoutubePlayer(
          controller: _youtubePlayerController,
          showVideoProgressIndicator: true,
          progressColors: ProgressBarColors(
            playedColor: AppColors.primaryColor,
            handleColor: AppColors.primaryColor,
          ),
          onEnded: (metaData) {
            _youtubePlayerController.toggleFullScreenMode();
          },
          topActions: [
            // const Spacer(),
            MyButton(
              height: 40,
              width: 100,
              onTap: _onExitFullScreen,
              text: "Done",
            ),
            // FilledButton(
            //   onPressed: () {
            //     // viewModel.onExitFullScreen();
            //   },
            //   child: const Text("Done"),
            // ),
          ],
        ),
        builder: (context, player) {
          return player;
        },
      ),
    );
  }*/
}
