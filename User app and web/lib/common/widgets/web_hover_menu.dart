import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'dart:async';

class WebHoverMenu extends StatefulWidget {
  final String title;
  final List<Widget> children;
  final Function onTap;
  const WebHoverMenu({super.key, required this.title, required this.children, required this.onTap});

  @override
  State<WebHoverMenu> createState() => _WebHoverMenuState();
}

class _WebHoverMenuState extends State<WebHoverMenu> {
  bool _isHovered = false;
  Timer? _timer;

  void _onEnter(bool isHovered) {
    if (isHovered) {
      _timer?.cancel();
      setState(() => _isHovered = true);
    } else {
      _timer = Timer(const Duration(milliseconds: 200), () {
        setState(() => _isHovered = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _onEnter(true),
      onExit: (_) => _onEnter(false),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          InkWell(
            onTap: widget.onTap as void Function()?,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                widget.title,
                style: robotoRegular.copyWith(
                  color: _isHovered ? Theme.of(context).primaryColor : null,
                ),
              ),
            ),
          ),
          if (_isHovered)
            Positioned(
              top: 30,
              left: 0,
              child: MouseRegion(
                onEnter: (_) => _onEnter(true),
                onExit: (_) => _onEnter(false),
                child: Container(
                  width: 200,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, spreadRadius: 2)],
                  ),
                  padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: widget.children,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
