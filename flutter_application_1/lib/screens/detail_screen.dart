import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likeCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: Container(
        width: double.infinity,
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.imageUrl.isNotEmpty)
                widget.imageUrl.startsWith('http://') ||
                        widget.imageUrl.startsWith('https://')
                    ? Image.network(
                        widget.imageUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, error, stackTrace) =>
                            _imageErrorPlaceholder,
                      )
                    : Image.asset(
                        widget.imageUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, error, stackTrace) =>
                            _imageErrorPlaceholder,
                      ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    widget.profileImageUrl.isEmpty
                        ? const CircleAvatar(child: Icon(Icons.person))
                        : CircleAvatar(
                            radius: ScreenUtil().setWidth(20),
                            backgroundImage:
                                widget.profileImageUrl.startsWith('http://') ||
                                    widget.profileImageUrl.startsWith(
                                      'https://',
                                    )
                                ? NetworkImage(widget.profileImageUrl)
                                : AssetImage(widget.profileImageUrl),
                          ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: widget.userName,
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          if (widget.date.isNotEmpty)
                            Row(
                              children: [
                                CustomText(
                                  text: widget.date,
                                  fontSize: ScreenUtil().setSp(15),
                                  color: Colors.grey,
                                ),
                                SizedBox(width: ScreenUtil().setWidth(3)),
                                Icon(
                                  Icons.public,
                                  color: Colors.grey,
                                  size: ScreenUtil().setSp(18),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: CustomText(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(14),
                  color: Colors.black,
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              const Divider(),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: _toggleLike,
                      icon: Icon(
                        _isLiked
                            ? Icons.thumb_up_alt
                            : Icons.thumb_up_alt_outlined,
                        color: _isLiked ? fbPrimary : fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: CustomText(
                        text: _likeCount == 0 ? 'Like' : _likeCount.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: _isLiked ? fbPrimary : fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: null,
                      icon: Icon(
                        Icons.comment,
                        color: Colors.grey,
                        size: ScreenUtil().setSp(12),
                      ),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: null,
                      icon: Icon(
                        Icons.share,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget get _imageErrorPlaceholder => const SizedBox(
    height: 180,
    child: Center(child: Icon(Icons.broken_image_outlined)),
  );
}
