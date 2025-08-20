Web Landing Page

/lib/common/widgets/responsive/

Purpose: Handles responsive design logic

- responsive_design.dart - Widget that chooses which layout to show based on screen size
- screens/desktop.dart - Complete layout template for desktop screens (includes nav + content +
  footer)
- screens/tablet.dart - Complete layout template for tablet screens
- screens/mobile.dart - Complete layout template for mobile screens

/lib/common/widgets/layouts/

Purpose: Provides reusable layout components and templates

- site_layout.dart - Main layout wrapper that combines responsive logic with layout templates
- headers/header.dart - Reusable header components
- sidebars/sidebar.dart - Reusable sidebar components

The original architecture flow was:

1. Each screen (Home, Values, Contact) uses SiteLayout
2. SiteLayout uses ResponsiveDesign to pick desktop/tablet/mobile
3. ResponsiveDesign uses the layout templates from /responsive/screens/
4. Each layout template includes nav bar + content + footer

Now with the MainShell approach:

- These directories are still useful for individual components
- But we bypass the full-page layouts since MainShell handles the shell structure
- We directly use ResponsiveDesign for content-only switching
- The layout templates could be refactored to be content-only or kept for other use cases

The responsive and layout directories provide a clean separation of concerns for building responsive,
template-based UIs across your app.

flutter build web --release --no-tree-shake-icons
vercel --prod
