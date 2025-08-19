import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class FooterController extends GetxController {
  static FooterController get instance => Get.find();

  final RxString hoveredLink = ''.obs;

  void setHoveredLink(String link) {
    hoveredLink.value = link;
  }

  void clearHover() {
    hoveredLink.value = '';
  }

  bool isLinkHovered(String link) {
    return hoveredLink.value == link;
  }

  Future<void> handleLinkTap(String href) async {
    if (href.startsWith('/')) {
      Get.toNamed(href);
    } else {
      await _launchUrl(href);
    }
  }

  Future<void> _launchUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Could not launch $url: $e');
      }
    }
  }

  static const footerData = {
    'sections': [
      {
        'heading': 'Company',
        'links': [
          {'label': 'Zuvo, Inc.', 'href': '/about'},
          {'label': 'Zuvo for Business', 'href': '/business'},
          {'label': 'Careers', 'href': '/careers'},
          {'label': 'Investors', 'href': '/investors'},
          {'label': 'Press Contact', 'href': '/press'},
          {'label': 'News', 'href': '/news'},
          {'label': 'z/ZUVO', 'href': 'https://www.reddit.com/r/RDDT'},
        ],
      },
      {
        'heading': 'Community',
        'links': [
          {'label': 'Zuvo.com', 'href': 'https://www.zuvo.com'},
          {'label': 'Zuvo for Community', 'href': '/community'},
          {'label': 'Zuvo Rules', 'href': '/rules'},
          {'label': 'Help Center', 'href': '/help'},
          {'label': 'Moderator Code of Conduct', 'href': '/moderator-code'},
        ],
      },
      {
        'heading': 'Privacy & Safety',
        'links': [
          {'label': 'Privacy Policy', 'href': '/privacy-policy'},
          {'label': 'User Agreement', 'href': '/user-agreement'},
          {'label': 'Transparency Report', 'href': '/transparency'},
          {
            'label': 'z/zuvosafety',
            'href': 'https://www.reddit.com/r/redditsafety'
          },
          {'label': 'Other Terms and Policies', 'href': '/other-terms'},
        ],
      },
    ],
    'socialMedia': [
      {'platform': 'Facebook', 'href': 'https://www.facebook.com/zuvo'},
      {'platform': 'Instagram', 'href': 'https://www.instagram.com/zuvo'},
      {'platform': 'X (Twitter)', 'href': 'https://twitter.com/zuvo'},
      {'platform': 'YouTube', 'href': 'https://www.youtube.com/zuvo'},
      {'platform': 'LinkedIn', 'href': 'https://www.linkedin.com/company/zuvo'},
    ],
    'legal': {
      'text': 'Copyright 2024 Zuvo, Inc. All rights reserved.',
      'link': 'https://www.zuvo.com',
    },
  };
}
