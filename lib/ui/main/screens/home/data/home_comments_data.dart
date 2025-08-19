class HomeCommentsData {
  final String comment;
  final String name;
  final double rating;

  HomeCommentsData({
    required this.comment,
    required this.name,
    required this.rating,
  });

  static List<HomeCommentsData> homeCommentsData = [
    HomeCommentsData(
      comment:
          'Zuv has completely changed how I discover travel destinations. It finds authentic experiences from real people, not just generic tourist spots!',
      name: 'Joe Ward',
      rating: 5,
    ),
    HomeCommentsData(
      comment:
          'I love how Zuvo connects me with photo-driven communities. Sharing my breaking-news snapshots has never been more engaging!',
      name: 'Tina Salloum',
      rating: 5,
    ),
    HomeCommentsData(
      comment:
          'The AI companion Zuv is incredible at understanding my interests. It surfaces the perfect posts and helps me plan my next trips effortlessly.',
      name: 'Nick Nader',
      rating: 5,
    ),
    HomeCommentsData(
      comment:
          'Finally found my perfect community on Zuvo! From game-day highlights to fan-theory sketches, there\'s a place for everything.',
      name: 'Katy Amine',
      rating: 5,
    ),
    HomeCommentsData(
      comment:
          'Zuvo\'s genuine conversations and real human connections make it stand out. Plus, the endless scroll of cute pets is addictive!',
      name: 'George Beaini',
      rating: 5,
    ),
    HomeCommentsData(
      comment:
          'Zuv acts like my personal smart planner. It maps out activities based on authentic stories from the community. Revolutionary!',
      name: 'Sam Altman',
      rating: 5,
    ),
  ];
}
