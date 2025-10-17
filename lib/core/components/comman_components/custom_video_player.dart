// import 'package:flutter/material.dart';
// import 'package:video_player/video_player.dart';
//
// class CustomVideoPlayer extends StatefulWidget {
//   final String url;
//   final double? width;
//   final double? height;
//   final BorderRadius? borderRadius;
//   final bool autoPlay;
//   final bool showControls;
//
//   const CustomVideoPlayer({
//     Key? key,
//     required this.url,
//     this.width,
//     this.height,
//     this.borderRadius,
//     this.autoPlay = false,
//     this.showControls = true,
//   }) : super(key: key);
//
//   @override
//   State<CustomVideoPlayer> createState() => _CustomVideoPlayerState();
// }
//
// class _CustomVideoPlayerState extends State<CustomVideoPlayer> {
//   late VideoPlayerController _controller;
//   bool _isInitialized = false;
//   bool _isPlaying = false;
//   bool _showControls = true;
//   bool _isLoading = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _initializeVideo();
//   }
//
//   void _initializeVideo() {
//     setState(() {
//       _isLoading = true;
//     });
//
//     _controller = VideoPlayerController.networkUrl(Uri.parse(widget.url));
//
//     _controller.initialize().then((_) {
//       setState(() {
//         _isInitialized = true;
//         _isLoading = false;
//       });
//
//       if (widget.autoPlay) {
//         _controller.play();
//         setState(() {
//           _isPlaying = true;
//         });
//       }
//     }).catchError((error) {
//       setState(() {
//         _isLoading = false;
//       });
//       debugPrint('Video initialization error: $error');
//     });
//
//     _controller.addListener(() {
//       if (_controller.value.isPlaying != _isPlaying) {
//         setState(() {
//           _isPlaying = _controller.value.isPlaying;
//         });
//       }
//     });
//   }
//
//   void _togglePlayPause() {
//     setState(() {
//       if (_controller.value.isPlaying) {
//         _controller.pause();
//         _isPlaying = false;
//       } else {
//         _controller.play();
//         _isPlaying = true;
//       }
//     });
//   }
//
//   void _toggleControls() {
//     setState(() {
//       _showControls = !_showControls;
//     });
//   }
//
//   String _formatDuration(Duration duration) {
//     String twoDigits(int n) => n.toString().padLeft(2, "0");
//     String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
//     String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
//     return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: widget.width ?? double.infinity,
//       height: widget.height ?? 200,
//       decoration: BoxDecoration(
//         borderRadius: widget.borderRadius ?? BorderRadius.circular(16),
//         color: Colors.black,
//       ),
//       child: ClipRRect(
//         borderRadius: widget.borderRadius ?? BorderRadius.circular(16),
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             // Video Player
//             if (_isInitialized)
//               GestureDetector(
//                 onTap: widget.showControls ? _toggleControls : null,
//                 child: SizedBox.expand(
//                   child: FittedBox(
//                     fit: BoxFit.cover,
//                     child: SizedBox(
//                       width: _controller.value.size.width,
//                       height: _controller.value.size.height,
//                       child: VideoPlayer(_controller),
//                     ),
//                   ),
//                 ),
//               )
//             else
//               Container(
//                 color: Colors.grey[300],
//                 child: const Center(
//                   child: Icon(
//                     Icons.video_library_outlined,
//                     size: 50,
//                     color: Colors.grey,
//                   ),
//                 ),
//               ),
//
//             // Loading Indicator
//             if (_isLoading)
//               Container(
//                 color: Colors.black54,
//                 child: const Center(
//                   child: CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                   ),
//                 ),
//               ),
//
//             // Play Button Overlay (like in your image)
//             if (!_isPlaying && _isInitialized && !_isLoading)
//               GestureDetector(
//                 onTap: _togglePlayPause,
//                 child: Container(
//                   width: 70,
//                   height: 70,
//                   decoration: BoxDecoration(
//                     color: Colors.red.withOpacity(0.9),
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.3),
//                         blurRadius: 10,
//                         spreadRadius: 2,
//                       ),
//                     ],
//                   ),
//                   child: const Icon(
//                     Icons.play_arrow,
//                     color: Colors.white,
//                     size: 40,
//                   ),
//                 ),
//               ),
//
//             // Video Controls (when playing)
//             if (_isPlaying && _showControls && widget.showControls)
//               Positioned(
//                 bottom: 0,
//                 left: 0,
//                 right: 0,
//                 child: Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.bottomCenter,
//                       end: Alignment.topCenter,
//                       colors: [
//                         Colors.black.withOpacity(0.7),
//                         Colors.transparent,
//                       ],
//                     ),
//                   ),
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       // Progress Bar
//                       VideoProgressIndicator(
//                         _controller,
//                         allowScrubbing: true,
//                         colors: const VideoProgressColors(
//                           playedColor: Colors.red,
//                           bufferedColor: Colors.grey,
//                           backgroundColor: Colors.white24,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//
//                       // Control Buttons Row
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           // Play/Pause Button
//                           GestureDetector(
//                             onTap: _togglePlayPause,
//                             child: Container(
//                               padding: const EdgeInsets.all(8),
//                               decoration: BoxDecoration(
//                                 color: Colors.white.withOpacity(0.2),
//                                 shape: BoxShape.circle,
//                               ),
//                               child: Icon(
//                                 _isPlaying ? Icons.pause : Icons.play_arrow,
//                                 color: Colors.white,
//                                 size: 24,
//                               ),
//                             ),
//                           ),
//
//                           // Duration Text
//                           if (_controller.value.isInitialized)
//                             Text(
//                               "${_formatDuration(_controller.value.position)} / ${_formatDuration(_controller.value.duration)}",
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 12,
//                               ),
//                             ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//
//             // Error State
//             if (!_isInitialized && !_isLoading)
//               Container(
//                 color: Colors.grey[300],
//                 child: const Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(
//                         Icons.error_outline,
//                         size: 50,
//                         color: Colors.grey,
//                       ),
//                       SizedBox(height: 8),
//                       Text(
//                         'Failed to load video',
//                         style: TextStyle(
//                           color: Colors.grey,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:legacy_sync/core/images/images.dart';
import 'package:video_player/video_player.dart';

class CustomVideoPlayer extends StatefulWidget {
  final String url;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final bool autoPlay;
  final bool showControls;

  const CustomVideoPlayer({
    Key? key,
    required this.url,
    this.width,
    this.height,
    this.borderRadius,
    this.autoPlay = false,
    this.showControls = true,
  }) : super(key: key);

  @override
  State<CustomVideoPlayer> createState() => _CustomVideoPlayerState();
}

class _CustomVideoPlayerState extends State<CustomVideoPlayer> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  bool _isPlaying = false;
  bool _showControls = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  void _initializeVideo() {
    setState(() {
      _isLoading = true;
    });

    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.url));

    _controller.initialize().then((_) {
      setState(() {
        _isInitialized = true;
        _isLoading = false;
      });

      if (widget.autoPlay) {
        _controller.play();
        setState(() {
          _isPlaying = true;
        });
      }
    }).catchError((error) {
      setState(() {
        _isLoading = false;
      });
      debugPrint('Video initialization error: $error');
    });

    _controller.addListener(() {
      if (_controller.value.isPlaying != _isPlaying) {
        setState(() {
          _isPlaying = _controller.value.isPlaying;
        });
      }
    });
  }

  void _togglePlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        _isPlaying = false;
      } else {
        _controller.play();
        _isPlaying = true;
      }
    });
  }

  void _seekBackward() {
    final currentPosition = _controller.value.position;
    final newPosition = currentPosition - const Duration(seconds: 15);
    _controller.seekTo(newPosition < Duration.zero ? Duration.zero : newPosition);
  }

  void _seekForward() {
    final currentPosition = _controller.value.position;
    final duration = _controller.value.duration;
    final newPosition = currentPosition + const Duration(seconds: 15);
    _controller.seekTo(newPosition > duration ? duration : newPosition);
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));

    if (duration.inHours > 0) {
      return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
    } else {
      return "$twoDigitMinutes:$twoDigitSeconds";
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? 200,
      decoration: BoxDecoration(
        borderRadius: widget.borderRadius ?? BorderRadius.circular(16),
        color: Colors.black,
      ),
      child: ClipRRect(
        borderRadius: widget.borderRadius ?? BorderRadius.circular(16),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Video Player
            if (_isInitialized)
              GestureDetector(
                onTap: widget.showControls ? _toggleControls : null,
                child: SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  ),
                ),
              )
            else
              Container(
                color: Colors.grey[300],
                child: const Center(
                  child: Icon(
                    Icons.play_circle_fill_rounded,
                    size: 50,
                    color: Colors.grey,
                  ),
                ),
              ),

            // Loading Indicator
            if (_isLoading)
              Container(
                color: Colors.black54,
                child: const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ),

            // Play Button Overlay (when paused)
            if (!_isPlaying && _isInitialized && !_isLoading)
              GestureDetector(
                onTap: _togglePlayPause,
                child: Container(
                  width: 50,
                  height: 50,
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    color: Color(0xfff52b59),
                    shape: BoxShape.circle,

                  ),
                  child:SizedBox(height: 20,width: 20,child: SvgPicture.asset(Images.ic_play_svg,height: 20,width: 20, fit: BoxFit.contain,)),
                ),
              ),

            // Video Controls (when playing) - Like your image
             if (_isPlaying && _showControls && widget.showControls && _isInitialized)
              Stack(
                children: [
                  // Center Controls (15s buttons + play/pause)
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // 15s Backward
                        GestureDetector(
                          onTap: _seekBackward,
                          child: Container(
                            width: 50,
                            height: 50,
                           padding: const EdgeInsets.all(10),
                            child: SvgPicture.asset(
                              Images.second_reverse_svg,
                              height: 28,
                              width: 28,
                            ),
                          ),
                        ),

                        // Play/Pause Button
                        GestureDetector(
                          onTap: _togglePlayPause,
                          child: Container(
                            width: 50,
                            height: 50,
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              color: Color(0xff6f6f70),
                              shape: BoxShape.circle,

                            ),
                            child:SizedBox(height: 20,width: 20,child: SvgPicture.asset(Images.ic_pause_svg,height: 20,width: 20, fit: BoxFit.contain,)),

                          ),
                        ),

                        // 15s Forward
                        GestureDetector(
                          onTap: _seekForward,
                          child: Container(
                            width: 50,
                            height: 50,
                            padding: const EdgeInsets.all(10),
                            child: SvgPicture.asset(
                              Images.second_forward_svg,
                              height: 28,
                              width: 28,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Bottom Progress Bar and Duration (like your image)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.7),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      child: Row(
                        children: [
                          // Progress Bar
                          Expanded(
                            child: VideoProgressIndicator(
                              _controller,
                              allowScrubbing: true,
                              padding: EdgeInsets.zero,
                              colors: const VideoProgressColors(
                                playedColor: Color(0xff866ffa),
                                bufferedColor: Color(0xffbbbbbb),
                                backgroundColor: Color(0xffbbbbbb),

                              ),
                            ),
                          ),

                          const SizedBox(width: 10),
                          Text(
                            _formatDuration(_controller.value.duration - _controller.value.position),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          )

                        ],
                      ),
                    ),
                  ),
                ],
              ),

            // Error State
            if (!_isInitialized && !_isLoading)
              Container(
                color: Colors.grey[300],
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 50,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Failed to load video',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}