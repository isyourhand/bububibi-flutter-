class Translation {
  static final Map<String, Map<String, String>> _translations = {
    'en': {
      'profile_name': "I'm Cyber Kitty Head",
      'profile_desc':
          '• Digital Product Designer | AI Art Buff | Process Optimization Obsessive',
      'profile_desc2':
          'AI Art Buff | Digital Product Designer | Process Optimization Obsessive',
      'profile_desc3': '• Process Optimization Obsessive',
      'main_title': 'Passionate creating great experiences for Digital Product',
      'talk_with_me': 'Talk with me',
      'see_my_work': 'See my work',
      'working_experience': 'Working experience',
      'awards_recognition': 'Awards & Recognition',
      'what_i_do': 'What I do',

      'selected_works': 'Selected works',

      'work_experience': 'Cross-border E-commerce',
      'amazon_store_operations': 'Amazon store operations',
      'amazon_summary': 'Reflection and summary on this work...',
      'award_1': 'Contribution Award',
      'award_2': '#1 in Monthly Sales Growth',
      'stable_diffusion_usage': 'stable diffusion usage',
      'stable_diffusion_desc': 'how to use SD draw correct pose and scense...',
      'CET-4': 'CET-4 Certificate',
      'CET-4_desc': 'College English Test',

      "skill_1_label": "Office Software",
      "skill_1_desc":
          "Proficient in commonly used software such as Office, Photoshop, and Premiere.",

      "skill_2_label": "Programming Languages",
      "skill_2_desc":
          "Experienced in programming and skilled in using Python, Flutter, Node.js, and other technologies to solve problems.",

      "skill_3_label": "AI Tools Application",
      "skill_3_desc":
          "Capable of leveraging AI tools such as large language models and Stable Diffusion for image generation to efficiently solve practical problems.",
    },
    'zh': {
      'profile_name': "我是黎永昕",
      'profile_desc': '• 数字产品设计师',
      'profile_desc2': 'AI 绘画专注者 | 数字产品设计师 | 流程优化强迫症',
      'profile_desc3': '• 流程优化强迫症',
      'main_title': '热衷于为数字产品创造出色体验',
      'talk_with_me': '联系我',
      'see_my_work': '查看我的作品',
      'working_experience': '工作经验',
      'awards_recognition': '奖项与证书',
      'what_i_do': '我能做什么',

      'selected_works': '精选作品',

      'work_experience': '跨境电商',
      'amazon_store_operations': '亚马逊店铺运营',
      'amazon_summary': '对这份工作的思考和总结。。。',
      'award_1': '贡献奖（使用 python 优化上架流程）',
      'award_2': '月度业绩增长第一名',
      'stable_diffusion_usage': 'AI 绘图的姿势与场景（Stable Diffusion）',
      'stable_diffusion_desc': '如何使用 SD 画出想要的姿势和场景...',
      'CET-4': 'CET-4 证书',
      'CET-4_desc': '全国大学英语四、六级考试',

      "skill_1_label": "办公软件",
      "skill_1_desc": "熟练使用 Office、Photoshop、Premiere 等常用软件",

      "skill_2_label": "编程语言",
      "skill_2_desc": "具备编程能力，熟练使用 Python、Flutter、Node.js 等技术栈解决问题",

      "skill_3_label": "AI 工具应用",
      "skill_3_desc": "能够运用大语言模型、Stable Diffusion 绘图等 AI 工具快速解决实际问题",
    },
  };

  static String text(String key, String language) {
    return _translations[language]?[key] ?? '';
  }
}
