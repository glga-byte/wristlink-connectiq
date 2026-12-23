import Toybox.Graphics;
import Toybox.Lang;

class HomeView extends WristLinkView {
    public function initialize(session, navigator) {
        WristLinkView.initialize(session, navigator);
    }

    public function isDark() {
        return _session.hasPending();
    }

    protected function buildLayout(m) {
        var dark = isDark();
        var foreground = UiTheme.foreground(dark);
        var muted = UiTheme.muted(dark);
        var layout = [];
        var badgeY = m.top(10, 38);
        var eyebrowY = m.y(44, 88);
        var titleY = m.y(60, 106);
        var cardY = m.top(88, 142);
        var cardHeight = m.y(82, 112);
        var summaryY = cardY + cardHeight + m.y(3, 12);
        var buttonY = summaryY + m.y(23, 32);
        var buttonWidth = m.y(98, 120);
        var menuWidth = m.y(78, 100);
        var buttonX = m.centerX - (buttonWidth + menuWidth + 8) / 2;

        layout.add(new UiCardDrawable(m.centerX - 79, badgeY, 158, 24, UiTheme.surface(dark), UiTheme.border(dark)));
        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.PhoneConnected), m, badgeY + 3, UiTypography.CAPTION, dark ? UiTheme.ACCENT : UiTheme.INK));
        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.AppEyebrow), m, eyebrowY, UiTypography.EYEBROW, dark ? UiTheme.ACCENT : UiTheme.TEAL));
        layout.add(UiFactory.centeredText(UiFactory.string(Rez.Strings.Inbox), m, titleY, UiTypography.TITLE, foreground));

        var cardColor = dark ? UiTheme.LIGHT_BACKGROUND : UiTheme.LIGHT_SURFACE;
        layout.add(new UiCardDrawable(m.contentX, cardY, m.contentWidth, cardHeight, cardColor, dark ? null : UiTheme.BORDER_LIGHT));
        layout.add(UiFactory.centeredText(UiFactory.string(dark ? Rez.Strings.PendingEyebrow : Rez.Strings.ReadyEyebrow), m, cardY + m.y(6, 10), UiTypography.EYEBROW, UiTheme.TEAL));
        layout.add(UiFactory.centeredText(dark ? DemoData.NAVIGATION_TITLE : UiFactory.string(Rez.Strings.NoPendingRequests), m, cardY + m.y(25, 34), Graphics.FONT_TINY, UiTheme.INK));
        layout.add(UiFactory.centeredText(dark ? DemoData.NAVIGATION_DESTINATION : UiFactory.string(Rez.Strings.SendFromPhone), m, cardY + m.y(54, 70), UiTypography.CAPTION, UiTheme.MUTED_LIGHT));

        var pendingCount = dark ? 1 : 0;
        var summary = Lang.format(UiFactory.string(Rez.Strings.InboxSummary), [pendingCount, _session.recentSummaryCount(), _session.noteCount()]);
        layout.add(UiFactory.centeredText(summary, m, summaryY, UiTypography.CAPTION, muted));
        var label = dark ? UiFactory.string(Rez.Strings.Open) : UiFactory.string(Rez.Strings.Recent);
        layout.add(UiFactory.button(label, :primary, :onPrimary, buttonX, buttonY, buttonWidth, 42, dark, true));
        layout.add(UiFactory.button(UiFactory.string(Rez.Strings.Menu), :secondary, :onSecondary, buttonX + buttonWidth + 8, buttonY, menuWidth, 42, dark, false));
        return layout;
    }

    public function activate(action) {
        if (action == :primary) {
            _navigator.showRoute(_session.hasPending() ? AppRoute.ROUTE_NAVIGATION : AppRoute.ROUTE_RECENT);
            return true;
        } else if (action == :secondary) {
            _navigator.showMenu();
            return true;
        }
        return false;
    }
}
